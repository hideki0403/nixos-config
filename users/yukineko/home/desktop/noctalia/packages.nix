{ pkgs, ... }: {
  home.packages = with pkgs; [
    hyprpicker
    (python3.withPackages (ps: [ ps.pillow ])) # NoctaliaPlugin: ClearClock (https://noctalia.dev/plugins/community/clearclock)
  ];
}
