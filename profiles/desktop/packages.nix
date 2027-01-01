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
    # FIXME: xwayland-satellite (>= 0.8.3) がnixpkgsに取り込まれたらpatchを消す
    (xwayland-satellite.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [
        (fetchpatch {
          url = "https://github.com/Supreeeme/xwayland-satellite/commit/4a247f78506f061cf3296e32aa62884f76ee0b07.patch";
          hash = "sha256-CSqbDy8YmY5Dv7BXCNGObKac4UGlqo0FrgYnF5858U4=";
        })
      ];
    }))
    vlc

    # IME
    fcitx5-mellow-themes

    # Tools
    yt-dlp
    wl-clipboard
  ];
}
