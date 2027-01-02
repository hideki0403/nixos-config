{
  pkgs,
  pkgs-stable,
  inputs,
  ...
}:
{
  home.packages = with pkgs; [
    # Software
    vscode.fhs
    zed-editor-fhs
    google-chrome
    (callPackage ../../../../pkgs/discord-phoenix { }) # FIXME: nixpkgに取り込まれたら消す
    (callPackage ../../../../pkgs/nimbra { })
    claude-code
    gimp
    spotifast
    vectorcraft
    photocraft
    file-roller
    # pgadmin4-desktopmode

    # Software (stable)
    # pkgs-stable.example

    # Tools
    wakeonlan
    lazygit
  ];

  programs.mangohud = {
    enable = true;
    settings = {
      no_display = true;
      fps = true;
      frametime = true;
      cpu_stats = true;
      cpu_temp = true;
      gpu_stats = true;
      gpu_temp = true;
    };
  };
}
