# FIXME: nixpkgに取り込まれたら消す
{
  lib,
  buildFHSEnv,
  brotli,
  fetchurl,
  makeDesktopItem,
  runCommand,
}:

let
  pname = "discord-phoenix";
  version = "2.0.101989";
  hash = "sha256:8db3777b002af772e2d6240ce61cb8360a52ab2f3bd8ba2e8caeed51e3862a6e"; # hash of stable:x86_64-linux

  payload =
    runCommand "${pname}-payload-${version}"
      {
        src = fetchurl {
          url = "https://stable.dl2.discordapp.net/distro/phoenix/stable/linux/x64/${version}/full.distro";
          inherit hash;
        };
        nativeBuildInputs = [ brotli ];
      }
      ''
        mkdir -p "$out"
        brotli -dc "$src" | tar -xf - --strip-components=1 -C "$out" files
      '';

  desktopItem = makeDesktopItem {
    name = "com.discord.libdiscord";
    desktopName = "Discord Phoenix";
    genericName = "Instant Messenger";
    exec = "${pname} %u";
    icon = "internet-chat";
    mimeTypes = [ "x-scheme-handler/discord" ];
    startupWMClass = "com.discord.libdiscord";
    categories = [
      "Network"
      "InstantMessaging"
    ];
  };
in
buildFHSEnv {
  inherit pname version;
  runScript = "${payload}/bin/discord-phoenix";
  profile = ''
    export GIO_EXTRA_MODULES=/usr/lib/gio/modules''${GIO_EXTRA_MODULES:+:$GIO_EXTRA_MODULES}
  '';
  targetPkgs =
    p: with p; [
      alsa-lib
      at-spi2-core
      cairo
      cups.lib
      dbus.lib
      expat
      glib
      libgbm
      libx11
      libxcb
      libxcomposite
      libxdamage
      libxext
      libxfixes
      libxkbcommon
      libxrandr
      nspr
      nss
      pango
      systemdLibs

      # Loaded at runtime by the host, media process and CEF helpers
      curl.out
      fontconfig
      gdk-pixbuf
      # Phoenix opens libgstapp-1.0.so.0 by name during video playback
      gst_all_1.gst-plugins-base
      gst_all_1.gstreamer
      gtk3
      krb5.lib
      libglvnd
      # Also linked by the media engine, but CEF loads it by name
      libpulseaudio
      libva
      libxcursor
      pciutils
      pipewire
      speechd-minimal
      vulkan-loader
      wayland

      glib-networking
      gst_all_1.gst-libav
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-good

      xdg-utils
      zenity
      mesa
    ];
  extraInstallCommands = ''
    mkdir -p "$out/share"
    ln -s ${desktopItem}/share/applications "$out/share/applications"
  '';
  meta = {
    description = "Discord's native desktop client";
    homepage = "https://discord.com/";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
