{inputs, ...}: {
  flake.homeModules.dev = {
    config,
    pkgs,
    ...
  }: let
    dir = "/home/kidskoding/nixos/modules/nvim/config";
    link = config.lib.file.mkOutOfStoreSymlink;
    system = pkgs.stdenv.hostPlatform.system;
    nightly = inputs.neovim-nightly-overlay.packages.${system}.default;
  in {
    home.packages = [nightly];

    xdg.configFile."nvim".source = link dir;

    home.file.".editorconfig".source = link "/home/kidskoding/nixos/modules/nvim/.editorconfig";

    # nightly ships both nvim.desktop and org.neovim.nvim.desktop (identical); hide the legacy one
    xdg.dataFile."applications/nvim.desktop".text = ''
      [Desktop Entry]
      Type=Application
      Name=Neovim
      Hidden=true
    '';
  };
}
