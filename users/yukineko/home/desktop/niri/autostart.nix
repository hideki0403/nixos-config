{ ... }: {
  programs.niri.settings.spawn-at-startup = [
    { command = [ "xwayland-satellite" ]; }
    {
      command = [
        "systemd-run"
        "--user"
        "discord-phoenix"
        "--start-minimized"
      ];
    }
    {
      command = [
        "systemd-run"
        "--user"
        "nimbra"
        "--background"
      ];
    }
  ];
}
