# user level configuration via home manager
{
  inputs,
  pkgs,
  ...
}: let
  system = pkgs.stdenv.hostPlatform.system;
in {
  imports = [inputs.rex.homeManagerModules.default];

  home.stateVersion = "26.11";

  programs.rex.enable = true;
  services.rex.enable = true;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/kidskoding/nixos";
  };

  programs.bat.enable = true;
  programs.btop.enable = true;
  programs.cava.enable = true;

  programs.ncspot = {
    enable = true;
    package = pkgs.ncspot.override {withCover = true;};
    settings.keybindings."Space" = "playpause";
  };

  # direnv: auto load / unload project-specific env variables upon `cd` / `..` respectively !!
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # tealdeer: a fast tldr client !!
  programs.tealdeer = {
    enable = true;
    settings.updates.auto_update = true;
  };

  home.packages = with pkgs; [
    # additional user system tools
    p7zip
    fd
    ffmpeg
    imagemagick
    jq
    just
    poppler-utils
    resvg
    ripgrep
    tree
    tree-sitter
    websocat
    zoxide

    # terminal apps
    basalt
    harlequin
    myx

    # cloud
    awscli2
    databricks-cli
    terraform

    # misc
    stripe-cli
    magic-wormhole-rs
    markitdown
    markitdown-mcp
    pastel
    rclone
    sshfs
    asciiquarium-transparent
    cbonsai
    cowsay
    dua
    fortune
    ghostscript
    gum
    mermaid-cli
    pipes
    presenterm
    tickrs
    timr-tui
    tty-clock
    wtf

    inputs.aoc-cli.packages.${system}.default
    inputs.matui.packages.${system}.default
    inputs.toofan.packages.${system}.default

    # aoc-tui: built from source !!
    (rustPlatform.buildRustPackage {
      pname = "aoc-tui";
      version = (pkgs.lib.importTOML "${inputs.aoc-tui}/Cargo.toml").package.version;
      src = inputs.aoc-tui;
      cargoLock.lockFile = "${inputs.aoc-tui}/Cargo.lock";
    })
  ];
}
