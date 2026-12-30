{ pkgs, ... }:
let
  genjyuu-gothic = pkgs.callPackage ../../pkgs/genjyuu-gothic { };
  google-fonts = (pkgs.google-fonts.override {
    fonts = [
      "Zen Maru Gothic"
      "Zen Kaku Gothic New"
      "Kiwi Maru"
    ];
  });
in
{
  fonts = {
    packages = with pkgs; [
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
      noto-fonts-cjk-sans-static
      noto-fonts-cjk-serif
      source-han-code-jp
      terminus_font
      cantarell-fonts
      nerd-fonts.jetbrains-mono
      ibm-plex
      plemoljp-hs
      genjyuu-gothic
      google-fonts
    ];

    fontDir.enable = true;

    fontconfig = {
      enable = true;

      defaultFonts = {
        serif = [
          "Noto Serif CJK JP"
          "Noto Color Emoji"
        ];
        sansSerif = [
          "Noto Sans CJK JP"
          "Noto Color Emoji"
        ];
        emoji = [ "Noto Color Emoji" ];
        monospace = [ "JetBrainsMono Nerd Font" ];
      };

      localConf = ''
        <?xml version="1.0"?>
        <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
        <fontconfig>
          <alias>
            <family>sans-serif</family>
            <prefer>
              <family>Noto Sans CJK JP</family>
            </prefer>
          </alias>

          <match target="pattern">
            <test name="family" qual="any">
              <string>Arial</string>
            </test>
            <edit name="family" mode="prepend" binding="strong">
              <string>Noto Sans CJK JP</string>
            </edit>
          </match>

          <match target="pattern">
            <test name="family" qual="any">
              <string>Helvetica</string>
            </test>
            <edit name="family" mode="prepend" binding="strong">
              <string>Noto Sans CJK JP</string>
            </edit>
          </match>

          <match target="pattern">
            <edit name="family" mode="append" binding="strong">
              <string>Noto Sans CJK JP</string>
            </edit>
          </match>
        </fontconfig>
      '';
    };
  };
}
