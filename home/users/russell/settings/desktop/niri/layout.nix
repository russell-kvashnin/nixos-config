{...}: {
  programs.niri.settings = {
    outputs."eDP-1".scale = 2.0;

    input.keyboard.xkb = {
      layout = "us,ru";
      options = "grp:caps_toggle";
    };

    layout = {
      gaps = 6;

      struts = {
        top = -6;
        bottom = -4;
      };

      center-focused-column = "never";

      preset-column-widths = [
        {proportion = 0.33333;}
        {proportion = 0.5;}
        {proportion = 0.66667;}
      ];

      default-column-width = {
        proportion = 0.5;
      };

      focus-ring = {
        enable = true;
        width = 1;
      };

      border = {
        enable = false;
      };
    };

    prefer-no-csd = true;

    cursor = {
      size = 24;
    };
  };
}
