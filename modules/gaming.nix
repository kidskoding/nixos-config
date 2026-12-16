{self, ...}: {
  flake.nixosModules.gaming = {
    home-manager.sharedModules = [self.homeModules.gaming];

    programs.steam = {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      gamescopeSession.enable = true;
    };

    programs.gamescope.enable = true;
    programs.gamemode.enable = true;
  };

  flake.homeModules.gaming = {pkgs, ...}: {
    home.packages = with pkgs; [
      prismlauncher
      wineWow64Packages.stable
      winetricks

      # gaming deps
      bottles
      dolphin-emu
      heroic
      lutris
    ];
  };
}
