{config, ...}: let
  paths = import ../../paths.nix {inherit config;};
in {
  programs.noctalia.settings = {
    bar.default = {
      reserve_space = true;
      margin_opposite_edge = 4;
    };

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
