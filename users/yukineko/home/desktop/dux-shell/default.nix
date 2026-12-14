{ inputs, ... }: {
  imports = [
    inputs.dms.homeModules.dank-material-shell
    inputs.dms.homeModules.niri
    ./settings.nix
    ./keybinds.nix
    ./symlink.nix
  ];
}
