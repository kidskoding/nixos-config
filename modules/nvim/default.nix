{
  inputs,
  theme,
  ...
}: {
  flake.homeModules.dev-core = {
    config,
    pkgs,
    ...
  }: let
    dir = "/home/kidskoding/nixos/modules/nvim/config";
    link = config.lib.file.mkOutOfStoreSymlink;
    system = pkgs.stdenv.hostPlatform.system;
    nightly = inputs.neovim-nightly-overlay.packages.${system}.default;
    neovim = pkgs.wrapNeovimUnstable (nightly // {inherit (pkgs.neovim-unwrapped) lua;}) {
      plugins = import ./config/plugins.nix pkgs.vimPlugins;
      wrapRc = false;
      wrapperArgs = ["--set" "NVIM_THEME" theme];
    };
  in {
    home.sessionVariables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };

    home.packages = [neovim];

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
