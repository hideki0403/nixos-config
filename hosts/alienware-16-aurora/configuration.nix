{ inputs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./bootloader.nix
    ./niri.nix
    ../../profiles/laptop
    ../../modules/services/docker
    ../../modules/hardware/nvidia
    ../../modules/networking/wired-8021x-univ
    ../../modules/hardware/secure-boot
    ../../users/yukineko/account.nix
  ];

  # System
  networking.hostName = "alienware-16-aurora";
  system.stateVersion = "25.11";
  hardware.enableAllFirmware = true;
  # TODO: MT7925のファームウェアが修正され次第nixpkgs-firmwareと合わせて削除する (NixOS/nixpkgs#610034)
  nixpkgs.overlays = [
    (_: prev: {
      inherit (inputs.nixpkgs-firmware.legacyPackages.${prev.stdenv.hostPlatform.system}) linux-firmware;
    })
  ];

  # GPU
  hardware.nvidia = {
    powerManagement.finegrained = true;
    dynamicBoost.enable = true;
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # User
  users.users.yukineko.extraGroups = [
    "networkmanager"
    "dialout"
  ];
  home-manager.users.yukineko = import ../../users/yukineko/home/laptop;
}
