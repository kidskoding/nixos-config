{self, ...}: {
  flake.nixosModules.agents = {
    home-manager.sharedModules = [self.homeModules.agents];
    sops.secrets."firecrawl/api_key".owner = "kidskoding";
  };

  flake.homeModules.agents = {pkgs, ...}: {
    xdg.configFile."herdr/config.toml".source = ./herdr/config.toml;

    home.packages = [pkgs.nodejs];

    home.sessionPath = ["$HOME/.bun/bin"];
  };
}
