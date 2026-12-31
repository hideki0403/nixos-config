let
  userConfig = import ../../identity.nix;
in
{ privateModule, ... }:
{
  imports = [
    ../base
    ./packages.nix
    ./fonts.nix
    ./mime-apps.nix
    ./niri
    # ./noctalia
    ./dux-shell
    ./gtk
    ./ghostty
    ./wezterm
    ./thunderbird
    ./gnome-keyrings
  ]
  ++ privateModule "users/${userConfig.username}/home/desktop";
}
