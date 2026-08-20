{config, ...}: let
  paths = import ../../paths.nix {inherit config;};
in {
  programs.noctalia.settings = {
    theme = {
      mode = "dark";
      source = "builtin";
      builtin = "Nord";
    };

    wallpaper = {
      enabled = true;
      default.path = "${paths.pictures.wallpapers}/default.jpg";
    };
  };
}
