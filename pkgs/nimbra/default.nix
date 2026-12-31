{
  lib,
  appimageTools,
  bubblewrap,
  fetchurl,
  makeFontsConf,
  noto-fonts-cjk-sans-static,
  python3,
  runCommand,
  writeShellScriptBin,
}:

let
  pname = "nimbra";
  version = "0.1.93";
  hash = "sha256:2adb4c858df7f2053cef277b95ee7aef1adcf0a52c0913a693ce037174b1fe43";

  src = fetchurl {
    url = "https://github.com/nimbra-mail/desktop/releases/download/v${version}/nimbra-${version}-linux-x86_64.AppImage";
    inherit hash;
  };

  contents = appimageTools.extract { inherit pname version src; };
  bwrap = writeShellScriptBin "bwrap" ''
    exec ${lib.getExe bubblewrap} \
      --ro-bind /nix/store /nix/store \
      --ro-bind-try /run/opengl-driver /run/opengl-driver \
      --ro-bind-try /etc/fonts /.host-etc/fonts \
      "$@"
  '';

  uiFont =
    runCommand "nimbra-ui-font" { nativeBuildInputs = [ (python3.withPackages (p: [ p.fonttools ])) ]; }
      ''
        mkdir -p "$out/share/fonts"
        python3 ${./rename-font.py} \
          ${noto-fonts-cjk-sans-static}/share/fonts/opentype/noto-cjk "$out/share/fonts"
      '';
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraPkgs = pkgs: [
    bwrap
    pkgs.gnutls
    pkgs.libtasn1
    pkgs.xdg-dbus-proxy
  ];
  profile = ''
    unset GIO_EXTRA_MODULES
    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ uiFont ]; }}
  '';
  extraInstallCommands = ''
    mkdir -p "$out/share"
    ln -s ${contents}/usr/share/{applications,icons} "$out/share/"
  '';
  meta = {
    description = "A native email client";
    homepage = "https://nimbra.me";
    license = lib.licenses.gpl3Plus;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
