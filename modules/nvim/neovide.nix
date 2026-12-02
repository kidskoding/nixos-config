{...}: {
  flake.homeModules.dev-core = {config, ...}: {
    programs.neovide = {
      enable = true;
      settings = {
        frame = "none";
        font = {
          normal = [config.stylix.fonts.monospace.name];
          size = config.stylix.fonts.sizes.terminal;
          features.${config.stylix.fonts.monospace.name} = ["-calt" "-liga" "-dlig"];
        };
      };
    };
  };
}
