{
  description = "yukineko's NixOS Flake Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-firmware.url = "github:NixOS/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6"; # TODO: MT7925のファームウェアが修正され次第削除する (NixOS/nixpkgs#610034)
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dms = {
      url = "github:duxlabs-dev/dux-shell/stable";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      sops-nix,
      ...
    }@inputs:
    let
      hasPrivateConfig = builtins.pathExists ./private && builtins.readDir ./private != { };
      flakeConfig = import ./config.nix;

      privateRoot = ./private/nix;

      privateModule =
        path:
        let
          target = privateRoot + "/${path}";
        in
        nixpkgs.lib.optional (hasPrivateConfig && builtins.pathExists target) target;

      mkHost =
        hostname:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit
              inputs
              hasPrivateConfig
              flakeConfig
              privateModule
              ;
            flakeRoot = ./.;
          };
          modules = [
            ./hosts/${hostname}/configuration.nix
            ./options
            sops-nix.nixosModules.sops
            home-manager.nixosModules.home-manager
            (
              { pkgs, ... }:
              let
                pkgs-stable = import inputs.nixpkgs-stable {
                  inherit (pkgs.stdenv.hostPlatform) system;
                  config.allowUnfree = true;
                };
              in
              {
                _module.args.pkgs-stable = pkgs-stable;
                home-manager.useUserPackages = true;
                home-manager.backupFileExtension = "backup";
                home-manager.extraSpecialArgs = {
                  inherit
                    inputs
                    hasPrivateConfig
                    privateModule
                    pkgs-stable
                    ;
                  flakeRoot = ./.;
                };
              }
            )
          ];
        };

      hostsDir = ./hosts;
      hostEntries = builtins.readDir hostsDir;
      hostDirs = nixpkgs.lib.filterAttrs (_: type: type == "directory") hostEntries;
      hostNames = builtins.attrNames hostDirs;

      testSupportedSystems = [
        "x86_64-linux"
      ];

      formatterSupportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "i686-darwin"
      ];
    in
    {
      nixosConfigurations = nixpkgs.lib.genAttrs hostNames mkHost;
      checks = nixpkgs.lib.genAttrs testSupportedSystems (
        system:
        import ./tests/nix {
          inherit inputs system;
          inherit (nixpkgs) lib;
          pkgs = nixpkgs.legacyPackages.${system};
          flakeRoot = ./.;
        }
      );
      formatter = nixpkgs.lib.genAttrs formatterSupportedSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        pkgs.nixfmt-tree.override {
          runtimeInputs = with pkgs; [
            statix
            deadnix
          ];
          settings.formatter = {
            deadnix = {
              command = "deadnix";
              options = [
                "--edit"
                "--no-lambda-pattern-names"
              ];
              includes = [ "*.nix" ];
              priority = -2;
            };
            statix = {
              command = pkgs.writeShellScript "statix-fix" ''for f in "$@"; do statix fix "$f"; done'';
              includes = [ "*.nix" ];
              priority = -1;
            };
          };
        }
      );
    };
}
