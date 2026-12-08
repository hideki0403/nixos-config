{ ... }: {
  programs.dank-material-shell = {
    enable = true;
    niri = {
      enableKeybinds = false;
      enableSpawn = true;
      includes.enable = false;
    };
  };
}
