{...}: {
  flake.homeModules.niri = {...}: {
    programs.niri.settings.layer-rules = [
      {
        matches = [{namespace = "^noctalia-wallpaper$";}];
        place-within-backdrop = true;
      }
    ];

    programs.niri.settings.window-rules = [
      {
        draw-border-with-background = false;
        clip-to-geometry = true;
        open-fullscreen = false;
        open-maximized = false;
      }
      {
        matches = [{is-active = false;}];
        opacity = 0.95;
      }
      {
        matches = [
          {app-id = "^vesktop$";}
          {app-id = "^spotify$";}
        ];
        default-column-width.proportion = 1.0;
      }
      {
        matches = [
          {
            app-id = "^steam$";
            title = "^notificationtoasts_[0-9]+_desktop$";
          }
        ];
        default-floating-position = {
          x = 10;
          y = 10;
          relative-to = "bottom-right";
        };
      }
      {
        matches = [
          {app-id = "^steam_app_.*$";}
          {app-id = "^gamescope$";}
        ];
        variable-refresh-rate = true;
      }
    ];
  };
}
