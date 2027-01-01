{ ... }: {
  programs.niri.settings.spawn-at-startup = [
    { command = [ "xwayland-satellite" ]; }
    { command = [ "discord-phoenix" "--start-minimized" ]; }
    { command = [ "nimbra" "--background" ]; }
  ];
}
