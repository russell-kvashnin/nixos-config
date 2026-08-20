{...}: {
  wayland.windowManager.hyprland.settings.exec-once = [
    # Polkit
    "systemctl --user start hyprpolkitagent"

    # Lid switch bug
    "dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY HYPRLAND_INSTANCE_SIGNATURE"
    "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"

    # Hypr stuff
    "hypridle"

    # Noctalia
    "noctalia"
  ];
}
