{
  lib,
  hostName ? "unknown",
  utilsLib,
  ...
}: let
  format =
    if hostName == "hugin"
    then "lua"
    else "hyprlang";
  colors = import ../../../../../modules/desktop/themes/nordic/apps/hyprland.nix {inherit utilsLib;};
in {
  imports =
    [./hyprcursor.nix ./hypridle.nix ./hyprpaper.nix ./hyprlock.nix]
    ++ lib.optionals (format == "hyprlang") (
      [./animations.nix ./binds.nix ./startup.nix ./windows.nix]
      ++ lib.optional (hostName == "hugin") ./settings_hugin.nix
    );
  wayland.windowManager.hyprland = {
    configType = format;
    # Register user startup after the systemd session hook.
    extraConfig = lib.mkIf (format == "lua") ''
      require("startup")
    '';
    extraLuaFiles = lib.mkIf (format == "lua") ({
        animations = ./lua/animations.lua;
        binds = ./lua/binds.lua;
        startup = {
          content = ./lua/startup.lua;
          autoLoad = false;
        };
      }
      // lib.optionalAttrs (hostName == "hugin") {
        hugin = ./lua/hugin.lua;
        theme = {
          autoLoad = false;
          content = "return { active = ${builtins.toJSON colors.borders.active}, inactive = ${builtins.toJSON colors.borders.inactive} }";
        };
      });
  };
}
