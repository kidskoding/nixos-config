# off switch: comment out `catppuccin` in the modules list in base.nix
{
  inputs,
  self,
  ...
}: {
  flake.nixosModules.catppuccin = {
    imports = [inputs.catppuccin.nixosModules.catppuccin];

    home-manager.sharedModules = [
      inputs.catppuccin.homeModules.catppuccin
      self.homeModules.catppuccin
    ];

    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";

      grub.enable = true;
      plymouth.enable = false;
      tty.enable = false;
    };
  };

  flake.homeModules.catppuccin = {
    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";

      cava.transparent = true;
    };

    # use catppuccin built in ports instead of stylix!
    stylix.targets = {
      cava.enable = false;
      rofi.enable = false;

      bat.colors.enable = false;
      btop.colors.enable = false;
      fish.colors.enable = false;
      fzf.colors.enable = false;
      ghostty.colors.enable = false;
      helix.colors.enable = false;
      lazygit.colors.enable = false;
      mpv.colors.enable = false;
      opencode.colors.enable = false;
      starship.colors.enable = false;
      yazi.colors.enable = false;
      zellij.colors.enable = false;
    };
  };
}
