{ ... }:
let
  dms =
    args:
    [
      "dms"
      "ipc"
      "call"
    ]
    ++ args;
in
{
  programs.niri.settings.binds = {
    # Volume
    # - output increase
    "XF86AudioRaiseVolume".action.spawn = dms [
      "audio"
      "increment"
      "5"
    ];
    # - output decrease
    "XF86AudioLowerVolume".action.spawn = dms [
      "audio"
      "decrement"
      "5"
    ];
    # - output mute
    "XF86AudioMute".action.spawn = dms [
      "audio"
      "mute"
    ];
    # - input increase
    "shift+XF86AudioRaiseVolume".action.spawn = dms [
      "mic"
      "increment"
      "5"
    ];
    # - input decrease
    "shift+XF86AudioLowerVolume".action.spawn = dms [
      "mic"
      "decrement"
      "5"
    ];
    # - input mute
    "shift+XF86AudioMute".action.spawn = dms [
      "audio"
      "micmute"
    ];
    # - open volume panel
    "control+XF86AudioMute".action.spawn = dms [
      "control-center"
      "openWith"
      "audioOutput"
    ];

    # Brightness
    "XF86MonBrightnessUp".action.spawn = dms [
      "brightness"
      "increment"
      "5"
      ""
    ];
    "XF86MonBrightnessDown".action.spawn = dms [
      "brightness"
      "decrement"
      "5"
      ""
    ];

    # Media
    "XF86AudioPlay".action.spawn = dms [
      "mpris"
      "playPause"
    ];
    "XF86AudioNext".action.spawn = dms [
      "mpris"
      "next"
    ];
    "XF86AudioPrev".action.spawn = dms [
      "mpris"
      "previous"
    ];

    # System
    "super+Space".action.spawn = dms [
      "spotlight"
      "toggle"
    ];
    "super+L".action.spawn = dms [
      "lock"
      "lock"
    ];
    "super+Grave".action.spawn = dms [
      "dash"
      "toggle"
      ""
    ];
    "super+V".action.spawn = dms [
      "clipboard"
      "toggle"
    ];
    "super+Escape".action.spawn = dms [
      "powermenu"
      "toggle"
    ];
    "super+Comma".action.spawn = dms [
      "settings"
      "toggle"
    ];

    # Others
    "super+Shift+C".action.spawn = [
      "dms"
      "color"
      "pick"
      "-a"
      "-l"
    ];
    "super+Shift+S".action.spawn = [
      "dms"
      "screenshot"
    ];
  };
}
