{...}: {
  flake.homeModules.dev-core = {config, ...}: {
    programs.neovide = {
      enable = true;
      settings = {
        frame = "none";
        font.features.${config.stylix.fonts.monospace.name} = ["-calt" "-liga" "-dlig"];
      };
    };
  };
}
