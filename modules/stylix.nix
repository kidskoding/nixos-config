{inputs, ...}: {
  flake.nixosModules.stylix = {
    config,
    lib,
    pkgs,
    ...
  }: {
    imports = [inputs.stylix.nixosModules.stylix];

    stylix = {
      enable = true;

      base16Scheme = {
        scheme = "Tokyo Night Moon";

        base00 = "#222436";
        base01 = "#1e2030";
        base02 = "#2d3f76";
        base03 = "#3b4261";
        base04 = "#636da6";
        base05 = "#828bb8";
        base06 = "#aeb4d1";
        base07 = "#c8d3f5";
        base08 = "#ff757f";
        base09 = "#ffc777";
        base0A = "#ffdf77";
        base0B = "#c3e88d";
        base0C = "#86e1fc";
        base0D = "#82aaff";
        base0E = "#fca7ea";
        base0F = "#c53b53";
      };

      # catppuccin macchiato, swap with the block above to go back
      # base16Scheme = {
      #   scheme = "Catppuccin Macchiato";
      #
      #   base00 = "#24273a";
      #   base01 = "#363a4f";
      #   base02 = "#494d64";
      #   base03 = "#6e738d";
      #   base04 = "#a5adcb";
      #   base05 = "#cad3f5";
      #   base06 = "#f4dbd6";
      #   base07 = "#b7bdf8";
      #   base08 = "#ed8796";
      #   base09 = "#f5a97f";
      #   base0A = "#eed49f";
      #   base0B = "#a6da95";
      #   base0C = "#8bd5ca";
      #   base0D = "#8aadf4";
      #   base0E = "#c6a0f6";
      #   base0F = "#f0c6c6";
      # };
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
    stylix.targets = {
      gnome.enable = false;
      kde.enable = false;
      qt.enable = false;
    };
  };
}
