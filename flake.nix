{
  description = "anirudh's nixos flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # home manager 🏠 !!
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # dendriticness 🌳 !!
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # advent of code cli ⭐ !!
    aoc-cli = {
      url = "github:kidskoding/aoc-cli";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # advent of code tui (package built from source via home.nix)
    aoc-tui = {
      url = "github:craftty-org/aoc-tui";
      flake = false;
    };

    # ai / coding agents ✴️ !!
    llm-agents.url = "github:numtide/llm-agents.nix";
    delta = {
      url = "github:zed-industries/delta-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # neovim nightly  !!
    neovim-nightly-overlay.url = "github:nix-community/neovim-nightly-overlay";

    # rust nightly 🦀 !!
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nix-bun: bun packaged as a nix flake, prebuilt from upstream releases 🥟 !!
    nix-bun = {
      url = "github:ryoppippi/nix-bun";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # nix-vite-plus: vite-plus packaged as a nix flake, prebuilt from upstream releases ⚡ !!
    nix-vite-plus = {
      url = "github:ryoppippi/nix-vite-plus";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # niri: an amazing 1D scrolling compositor for wayland 📜 !!
    niri.url = "github:sodiboo/niri-flake";

    # noctalia: a desktop shell for Wayland wms (window managers) 🌙 !!
    noctalia = {
      url = "github:kidskoding/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # noctalia greeter: a minimal Wayland login screen for greetd) 🌙 !!
    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # stylix: nix in style 💎 !!
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # catppuccin: a soothing pastel theme 🐈 !!
    catppuccin = {
      url = "github:catppuccin/nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # disko: a declarative disk layout for nix 💽 !!
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # sops: manage your secrets with nix 🤫 !!
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # misc
    matui.url = "github:pkulak/matui"; # matui: a matrix tui client
    toofan = {
      # toofan: a tui to test your typing speed ⌨️ !!
      url = "github:vyrx-dev/toofan";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # browsers
    #
    # zen: a calm gecko/firefox based web browser 🪷 !!
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    # cromite: chromium based browser (for when i need it)
    cromite = {
      url = "github:Impqxr/cromite-nix-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    browseros-ai = {
      url = "github:Hill-Brandon-M/browseros-ai";
    };

    # artcraft: rust clones of the original creative/office apps from adobe 🎨 !!
    artcraft-nix.url = "github:applicative-systems/artcraft-nix";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake {inherit inputs;}
    (inputs.import-tree.matchNot ".*/nvim/config/.*" ./modules);
}
