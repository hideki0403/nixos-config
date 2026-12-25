{ pkgs, pkgs-stable, inputs, ... }: {
  home.packages = with pkgs; [
    # Software
    vscode.fhs
    zed-editor-fhs
    google-chrome
    (callPackage ../../../../pkgs/discord-phoenix { }) # FIXME: nixpkgに取り込まれたら消す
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
}
