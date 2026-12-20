{self, ...}: {
  flake.nixosModules.dev.home-manager.sharedModules = [self.homeModules.dev];
}
