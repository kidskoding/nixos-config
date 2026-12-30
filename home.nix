# user level configuration (via home manager)
{
  inputs,
  pkgs,
  ...
}: let
  system = pkgs.stdenv.hostPlatform.system;
in {
  home.sessionVariables = {
    EDITOR = "zeditor --wait";
    VISUAL = "zeditor --wait";
    TSDK = "${pkgs.typescript_5}/lib/node_modules/typescript/lib";
    # use old way for initializing projects with uv!
    UV_NO_PROJECT = 1;
  };

  # adds installed binaries to PATH
  home.sessionPath = [
    "$HOME/.local/bin" # (for binaries installed via `uv tool install`, `pipx`, etc.)
    "$HOME/.cargo/bin" # (for binaries installed via `cargo install` / `cargo binstall`)
    "$HOME/go/bin" # (for binaries installed via `go install`)
    "$HOME/.bun/bin" # (for binaries installed via `bun add -g`)
  ];

  # ncspot: a spotify tui 🎧 !!
  programs.ncspot = {
    enable = true;
    package = pkgs.ncspot.override {withCover = true;};
    settings.keybindings."Space" = "playpause";
  };

  # direnv: auto load / unload project-specific env variables upon `cd` / `..` respectively 📂 !!
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # tealdeer: a fast tldr client 📖 !!
  programs.tealdeer = {
    enable = true;
    settings.updates.auto_update = true;
  };

  # additional cli essentials
  # (configured via home-manager so it can control the themeing via
  # catppuccin/nix)
  programs.bat.enable = true;
  programs.btop.enable = true;
  programs.cava.enable = true;

  home.packages = with pkgs; [
    # essential user tools 🧰 !!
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

    # tui / cli tools 🖥️ !!
    basalt
    dua
    figlet
    gum
    mdbook
    myx
    pastel
    pre-commit
    presenterm
    tickrs
    timr-tui
    wtf

    # files 📁 !!
    ghostscript
    magic-wormhole-rs
    rclone

    # fun 🎉 !!
    asciiquarium-transparent
    cbonsai
    cowsay
    fortune
    pipes
    tty-clock

    inputs.aoc-cli.packages.${system}.default
    inputs.matui.packages.${system}.default
    inputs.toofan.packages.${system}.default

    # aoc-tui: built from source 🎄 !!
    (rustPlatform.buildRustPackage {
      pname = "aoc-tui";
      version = (pkgs.lib.importTOML "${inputs.aoc-tui}/Cargo.toml").package.version;
      src = inputs.aoc-tui;
      cargoLock.lockFile = "${inputs.aoc-tui}/Cargo.lock";
    })
  ];

  home.stateVersion = "26.11";
}
