{ pkgs, ... }:
{
  programs.niri.enable = true;
  programs.firefox.enable = true;
  programs.xwayland.enable = true;
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
    extraCompatPackages = with pkgs; [
      # dwproton-bin
      proton-ge-bin
    ]
    ;
  };

  environment.systemPackages = with pkgs; [
    # Software
    ghostty
    seahorse
    nautilus
    keyd
    tail-tray
    xwayland-satellite
    vlc

    # IME
    fcitx5-mellow-themes

    # Tools
    yt-dlp
    wl-clipboard
  ];
}
