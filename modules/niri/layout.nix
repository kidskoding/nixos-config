{...}: {
  flake.homeModules.niri = {config, ...}: let
    c = config.lib.stylix.colors.withHashtag;
  in {
    programs.niri.settings.layout = {
      gaps = 0;
      struts = {
        left = 6;
        right = 6;
        top = 6;
        bottom = 6;
      };

      # transparent so the wallpaper in the backdrop shows through, both on
      # the desktop and between workspaces in the overview
      background-color = "transparent";

      center-focused-column = "on-overflow";
      default-column-width.proportion = 0.5;
      preset-column-widths = [
        {proportion = 0.33333;}
        {proportion = 0.5;}
        {proportion = 0.66667;}
        {proportion = 1.0;}
      ];

      focus-ring.enable = false;

      border = {
        enable = true;
        width = 3;
        active.color = c.base0D;
        inactive.color = c.base01;
      };

      shadow = {
        enable = true;
        softness = 20;
        color = "${c.base00}ee";
      };
    };
  };
}
