{ ... }: {
  services.keyd = {
    enable = true;
    keyboards = {
      default = {
        ids = [ "*" ];
        settings = {
          main = {
            capslock = "katakanahiragana";
            rightshift = "rightshift";
          };
          control = {
            capslock = "capslock";
          };
        };
      };
    };
  };
}
