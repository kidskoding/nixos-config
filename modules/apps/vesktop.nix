{...}: {
  flake.homeModules.desktop = {...}: {
    programs.vesktop.enable = true;

    stylix.targets.vesktop.colors.enable = false;
  };
}
