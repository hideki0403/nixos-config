{ lib, ... }: {
  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub.enable = lib.mkForce false;
    timeout = 2;

    limine = {
      enable = true;
      maxGenerations = 5;
      secureBoot.enable = true;
    };
  };
}
