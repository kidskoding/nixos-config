{self, ...}: {
  flake.nixosModules.gaming = {
    home-manager.sharedModules = [self.homeModules.gaming];

    # steam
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
    # minecraft
    programs.prismlauncher = {
      enable = true;

      settings = {
        JavaPath = "java";
        MinMemAlloc = 512;
        MaxMemAlloc = 4096;
      };
    };

    home.packages = with pkgs; [
      wineWow64Packages.stable
      winetricks

      # gaming deps
      bottles
      dolphin-emu
      heroic
      lutris

      # game dev
      godot-mono
    ];

    xdg.dataFile."godot/export_templates".source = "${pkgs.godotPackages.export-templates-mono-bin}/share/godot/export_templates";
  };
}
