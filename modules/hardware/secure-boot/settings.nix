{ lib, ... }: {
  nixpkgs.overlays = [
    (final: prev: {
      limine-install-ng = prev.limine-install-ng.overrideAttrs {
        postPatch = ''
          substituteInPlace src/install/conf.rs --replace-fail "/+{distro} generations" "/generations"
          substituteInPlace src/tests.rs --replace-fail "/+NixOS generations" "/generations"
        '';
      };
    })
  ];

  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub.enable = lib.mkForce false;
    timeout = 2;

    limine = {
      enable = true;
      enableNg = true;
      secureBoot.enable = true;
      style = {
        wallpapers = [ ];
        interface = {
          brandingColor = "AAAAAA";
          helpColor = "AAAAAA";
        };
        graphicalTerminal.palette = "000000;AA0000;00AA00;AA5500;0000AA;AA00AA;AAAAAA;AAAAAA";
      };
    };
  };
}
