{config, ...}: let
  term = "wezterm";
in {
  programs.niri.settings.binds = with config.lib.niri.actions; {
    "Mod+Return".action = spawn term;
    "Mod+Shift+Q".action = close-window;

    # Лаунчер noctalia (или оставьте tofi, если он привычнее)
    "Mod+D".action = spawn "noctalia-shell" "ipc" "call" "launcher" "toggle";
    "Mod+Shift+D".action = spawn "tofi-run";

    "Mod+X".action = quit;
    "Mod+F".action = fullscreen-window;
    "Mod+Space".action = toggle-window-floating;

    # Лок через noctalia вместо hyprlock
    "Mod+Ctrl+L".action =
      spawn "sh" "-c"
      "playerctl pause; noctalia-shell ipc call lockScreen toggle";

    # Display select
    "Mod+Period".action = focus-monitor-next;
    "Mod+Comma".action = focus-monitor-previous;

    # Windows control
    "Mod+H".action = focus-column-left;
    "Mod+J".action = focus-window-down;
    "Mod+K".action = focus-window-up;
    "Mod+L".action = focus-column-right;

    "Mod+Shift+H".action = move-column-left;
    "Mod+Shift+L".action = move-column-right;
    "Mod+Shift+J".action = move-window-down;
    "Mod+Shift+K".action = move-window-up;

    "Mod+Shift+Period".action = move-window-to-monitor-next;
    "Mod+Shift+Comma".action = move-window-to-monitor-previous;

    # Workspaces
    # "Mod+1".action = focus-workspace 1;
    # "Mod+2".action = focus-workspace 2;
    # "Mod+3".action = focus-workspace 3;
    # "Mod+4".action = focus-workspace 4;
    # "Mod+5".action = focus-workspace 5;
    # "Mod+6".action = focus-workspace 6;
    # "Mod+7".action = focus-workspace 7;
    # "Mod+8".action = focus-workspace 8;
    # "Mod+9".action = focus-workspace 9;
    # "Mod+0".action = focus-workspace 10;

    # "Mod+Shift+1".action = move-column-to-workspace 1;
    # "Mod+Shift+2".action = move-column-to-workspace 2;
    # "Mod+Shift+3".action = move-column-to-workspace 3;
    # "Mod+Shift+4".action = move-column-to-workspace 4;
    # "Mod+Shift+5".action = move-column-to-workspace 5;
    # "Mod+Shift+6".action = move-column-to-workspace 6;
    # "Mod+Shift+7".action = move-column-to-workspace 7;
    # "Mod+Shift+8".action = move-column-to-workspace 8;
    # "Mod+Shift+9".action = move-column-to-workspace 9;
    # "Mod+Shift+0".action = move-column-to-workspace 10;

    # Print — весь экран, Mod+Shift+S — выделение области (как в Hyprland)
    "Print".action.screenshot-screen = [];
    "Mod+Shift+S".action.screenshot = [];

    # Audio — работают на локскрине
    "XF86AudioMute" = {
      allow-when-locked = true;
      action = spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SINK@" "toggle";
    };
    "XF86AudioMicMute" = {
      allow-when-locked = true;
      action = spawn "wpctl" "set-mute" "@DEFAULT_AUDIO_SOURCE@" "toggle";
    };
    "XF86AudioLowerVolume" = {
      allow-when-locked = true;
      action = spawn "wpctl" "set-volume" "-l" "1.0" "@DEFAULT_AUDIO_SINK@" "5%-";
    };
    "XF86AudioRaiseVolume" = {
      allow-when-locked = true;
      action = spawn "wpctl" "set-volume" "-l" "1.0" "@DEFAULT_AUDIO_SINK@" "5%+";
    };
    "XF86AudioPlay" = {
      allow-when-locked = true;
      action = spawn "playerctl" "play-pause";
    };

    # Brightness
    "XF86MonBrightnessDown" = {
      allow-when-locked = true;
      action = spawn "brightnessctl" "set" "5%-";
    };
    "XF86MonBrightnessUp" = {
      allow-when-locked = true;
      action = spawn "brightnessctl" "set" "5%+";
    };
  };
}
