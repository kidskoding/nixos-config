{...}: {
  flake.homeModules.desktop = {...}: {
    programs.zed-editor = {
      enable = true;
      extensions = [
        "nix"
      ];

      userSettings = {
        vim_mode = true;
        icon_theme = "Flow Deep";
      };
    };

    catppuccin.zed.icons.enable = false;
    stylix.targets.zed.colors.enable = false;
  };
}
