{inputs, ...}: {
  flake.nixosModules.theme = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [
      inputs.stylix.nixosModules.stylix
      inputs.catppuccin.nixosModules.catppuccin
    ];

    home-manager.sharedModules = [inputs.catppuccin.homeModules.catppuccin];

    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";

      grub.enable = true;
      plymouth.enable = false;
      tty.enable = false;
    };

    stylix = {
      enable = true;

      base16Scheme = {
        scheme = "Catppuccin Macchiato";

        base00 = "#24273a";
        base01 = "#363a4f";
        base02 = "#494d64";
        base03 = "#6e738d";
        base04 = "#a5adcb";
        base05 = "#cad3f5";
        base06 = "#f4dbd6";
        base07 = "#b7bdf8";
        base08 = "#ed8796";
        base09 = "#f5a97f";
        base0A = "#eed49f";
        base0B = "#a6da95";
        base0C = "#8bd5ca";
        base0D = "#8aadf4";
        base0E = "#c6a0f6";
        base0F = "#f0c6c6";
      };
      polarity = "dark";

      fonts = {
        monospace = lib.mkDefault {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font Mono";
        };

        sansSerif = lib.mkDefault {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font Propo";
        };

        serif = config.stylix.fonts.sansSerif;
        sizes = {
          terminal = 14;
          applications = 12;
          desktop = 11;
          popups = 11;
        };
      };

      cursor = {
        package = pkgs.adwaita-icon-theme;
        name = "Adwaita";
        size = 32;
      };

      opacity.terminal = 0.85;

      targets = {
        console.enable = false;
        grub.enable = false;
        nixos-icons.enable = false;
        plymouth.enable = false;
        qt.enable = false;
      };
    };
  };

  flake.homeModules.base = {
    catppuccin = {
      enable = true;
      autoEnable = true;
      flavor = "macchiato";
      cava.transparent = true;
    };

    # use catppuccin built in ports instead of stylix!
    stylix.targets = {
      cava.enable = false;
      gnome.enable = false;
      kde.enable = false;
      qt.enable = false;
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
