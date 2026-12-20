{self, ...}: {
  flake.nixosModules.agents = {
    home-manager.sharedModules = [self.homeModules.agents];
    sops.secrets."firecrawl/api_key".owner = "kidskoding";
  };

  flake.homeModules.agents = {
    xdg.configFile."herdr/config.toml".source = ./herdr/config.toml;
  };
}
