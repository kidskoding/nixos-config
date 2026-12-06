{inputs, ...}: {
  flake.nixosModules.catppuccin = {
    imports = [inputs.catppuccin.nixosModules.catppuccin];

    home-manager.sharedModules = [inputs.catppuccin.homeModules.catppuccin];

    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";

      grub.enable = true;
      plymouth.enable = false;
      tty.enable = false;
    };
  };

  flake.homeModules.base = {
    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";

      cava.transparent = true;
    };
  };
}
