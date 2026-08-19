{...}: {
  wayland.windowManager.hyprland.settings = {
    windowrule = [
      # File manager
      # "float on, match:title:^(Open File)$"

      # "float on, match:class:^(org.pulseaudio.pavucontrol)$"

      # # JetBrains
      # "rounding 0, match:class:^(jetbrains-goland)$ match:title:^(Settings)$"
    ];
  };
}
