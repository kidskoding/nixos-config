{inputs, ...}: {
  flake.nixosModules.catppuccin = {
    imports = [inputs.catppuccin.nixosModules.catppuccin];

    home-manager.sharedModules = [inputs.catppuccin.homeModules.catppuccin];

    catppuccin = {
      enable = false;
      autoEnable = false;
      flavor = "macchiato";

      grub.enable = false;
      plymouth.enable = false;
      tty.enable = false;
    };
  };

  flake.homeModules.base = {
    catppuccin = {
      enable = false;
      autoEnable = false;
      flavor = "macchiato";

      cava.transparent = true;
    };
  };
}
