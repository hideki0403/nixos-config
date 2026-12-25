{ lib, ... }:
let
  assoc = app: types: lib.genAttrs types (_: [ app ]);

  applications =
    # Images
    assoc "org.gnome.Loupe.desktop" [
      "image/jpeg"
      "image/png"
      "image/gif"
      "image/webp"
      "image/svg+xml"
    ]
    # Browser
    // assoc "google-chrome.desktop" [
      "text/html"
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "x-scheme-handler/about"
      "x-scheme-handler/unknown"
      "application/pdf"
      "application/vnd.comicbook+zip"
      "application/vnd.comicbook-rar"
      "application/x-bzpdf"
      "application/x-ext-pdf"
      "application/x-gzpdf"
    ]
    # Mail
    // assoc "thunderbird.desktop" [
      "x-scheme-handler/mailto"
      "x-scheme-handler/mid"
      "message/rfc822"
    ]
    # Text
    // assoc "dev.zed.Zed.desktop" [
      "application/json"
      "application/x-zerosize"
      "text/markdown"
      "text/plain"
      "text/x-c++src"
      "text/x-csrc"
      "text/x-python"
      "text/x-shellscript"
    ]
    # Media
    // assoc "vlc.desktop" [
      "audio/aac"
      "audio/mpeg"
      "audio/ogg"
      "audio/wav"
      "audio/webm"
      "audio/x-flac"
      "video/avi"
      "video/mp4"
      "video/mpeg"
      "video/quicktime"
      "video/webm"
      "video/x-matroska"
      "video/x-msvideo"
    ]
    # Files
    // assoc "org.gnome.Nautilus.desktop" [
      "inode/directory"
      "x-scheme-handler/file"
      "x-scheme-handler/sftp"
      "application/zip"
      "application/x-7z-compressed"
      "application/vnd.rar"
      "application/gzip"
      "application/x-tar"
      "application/x-compressed-tar"
      "application/x-bzip2-compressed-tar"
      "application/x-xz-compressed-tar"
      "application/x-zstd-compressed-tar"
    ];
in
{
  xdg.configFile."mimeapps.list".force = true;

  xdg.mimeApps = {
    enable = true;
    associations.added = applications;
    defaultApplications = applications;
  };
}
