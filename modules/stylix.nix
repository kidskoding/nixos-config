{inputs, ...}: let
  # catppuccin or gruvbox: a file in ./themes and a folder in nvim's lua/config/themes
  theme = "gruvbox";
in {
  _module.args = {inherit theme;};

  flake.nixosModules.stylix = {
    config,
    lib,
    pkgs,
    ...
  }: let
    scheme = lib.importTOML ./themes/${theme}.toml;
  in {
    imports = [inputs.stylix.nixosModules.stylix];

    stylix = {
      enable = true;

      base16Scheme = removeAttrs scheme ["polarity"];
      inherit (scheme) polarity;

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
