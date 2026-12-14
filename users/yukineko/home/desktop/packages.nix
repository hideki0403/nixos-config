{ pkgs, pkgs-stable, inputs, ... }: {
  home.packages = with pkgs; [
    # Software
    vscode.fhs
    zed-editor-fhs
    google-chrome
    (callPackage ../../../../pkgs/discord-phoenix { }) # FIXME: nixpkgに取り込まれたら消す
    claude-code
    gimp
    # pgadmin4-desktopmode

    # Software (stable)
    # pkgs-stable.example

    # Software (from flake)
    inputs.spotifast.packages."${pkgs.stdenv.hostPlatform.system}".default

    # Tools
    wakeonlan
    lazygit
  ];
}
