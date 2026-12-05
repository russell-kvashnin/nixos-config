{...}: {
  programs.niri.settings = {
    input.keyboard.xkb = {
      layout = "us,ru";
      options = "grp:caps_toggle";
    };

    layout = {
      gaps = 8;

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
        width = 2;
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
