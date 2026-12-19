{...}: {
  flake.homeModules.desktop = {pkgs, ...}: {
    home.packages = [
      (pkgs.writeShellApplication {
        name = "flow-icons-zed";
        runtimeInputs = [pkgs.git pkgs.nodejs];
        text = builtins.readFile ../../scripts/flow-icons-zed.sh;
      })
    ];

    programs.zed-editor = {
      enable = true;
      extensions = [
        "nix"
      ];

      userSettings = {
        vim_mode = true;
        icon_theme = "Flow Deep";
      };
    };

    catppuccin.zed.icons.enable = false;
    stylix.targets.zed.colors.enable = false;
  };
}
