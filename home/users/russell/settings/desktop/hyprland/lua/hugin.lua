local theme = require("theme")

hl.monitor({ output = "eDP-1", mode = "3840x2400@59.99", position = "0x0", scale = 2 })
hl.monitor({ output = "DP-6", mode = "3440x1440@59.99", position = "3840x0", scale = 1 })

hl.env("XCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland")
hl.env("GDK_SCALE", "2")
hl.env("GDK_DPI_SCALE", "1")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("GALLIUM_DRIVER", "iris")
hl.env("LIBVA_DRIVER_NAME", "iHD")

hl.config({
    debug = { disable_logs = true },
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:caps_toggle",
        sensitivity = 0.2,
        follow_mouse = 0,
        float_switch_override_focus = 0,
        touchpad = {
            natural_scroll = true,
            clickfinger_behavior = true,
            middle_button_emulation = true,
            tap_to_click = true,
            drag_lock = true,
            scroll_factor = 0.8,
            disable_while_typing = true,
        },
    },
    general = {
        gaps_in = 5, gaps_out = 5, border_size = 1,
        col = { active_border = theme.active, inactive_border = theme.inactive },
    },
    gestures = {
        workspace_swipe_distance = 400,
        workspace_swipe_invert = true,
        workspace_swipe_min_speed_to_force = 15,
        workspace_swipe_cancel_ratio = 0.15,
        workspace_swipe_create_new = true,
    },
    misc = {
        animate_manual_resizes = true,
        animate_mouse_windowdragging = true,
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
    },
    xwayland = { force_zero_scaling = true },
})
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
