{...}: {
  flake.homeModules.desktop = {...}: {
    programs.zed-editor = {
      enable = true;
      extensions = [
        "nix"
      ];

      userSettings = {
        vim_mode = true;
      };
    };

    stylix.targets.zed.colors.enable = false;
  };
}
