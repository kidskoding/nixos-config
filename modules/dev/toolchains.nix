{inputs, ...}: {
  flake.homeModules.dev = {pkgs, ...}: let
    system = pkgs.stdenv.hostPlatform.system;
  in {
    # java 21 ☕ !!
    programs.java = {
      enable = true;
      package = pkgs.jdk21;
    };

    home.packages = with pkgs; [
      inputs.blood-nix.packages.${system}.default # blood 🩸 !!

      # c / c++ ⚙️ !!
      bear # bear: records a build into compile_commands.json for clangd
      (lib.hiPrio clang-tools) # clang-tools: clangd language server, clang-format and clang-tidy
      cmake # cmake: generates build files for c / c++ projects
      libtool # libtool: builds shared libraries for autotools projects
      xmake # xmake: lua-based build tool and package manager
      ninja # ninja: fast build runner, used by cmake / meson
      valgrind # valgrind: finds memory leaks and bad memory access
      doxygen # doxygen: generates docs from code comments

      dotnet-sdk_11 # csharp #️⃣ !!

      # docs 📚 !!
      typst # typst: markup typesetter, a modern latex alternative
      mdbook # mdbook: builds a book website from markdown files
      mdbook-mermaid # mdbook-mermaid: renders mermaid diagrams in mdbook
      pandoc # pandoc: converts between document formats (md, docx, pdf, html)

      elmPackages.elm # elm 🌳 !!

      # go 🐹 !!
      go
      # additional amazing go binaries
      air # air: live reload for go apps
      delve # delve: go debugger
      golangci-lint # golangci-lint: runs many go linters at once
      gomodifytags # gomodifytags: add / remove struct field tags
      gore # gore: go REPL
      gotests # gotests: generate table-driven tests from code
      (lib.lowPrio gotools) # gotools: official extra go tools from the go team (goimports, stringer, godoc); lowPrio so ruby's bundle wins

      # haskell λ !!
      ghc
      cabal-install

      # java ☕ !!
      gradle
      kotlin
      scala_3

      # web / javascript / typescript 🌐 !!
      inputs.nix-bun.packages.${system}.default
      nodejs
      pnpm
      typescript
      inputs.nix-vite-plus.packages.${system}.default
      stylelint

      julia # julia 🔴🟢🟣 !!

      # lua(u) / fennel 🌙 !!
      lua
      luau
      luarocks
      luaPackages.fennel

      # ocaml 🐫 !!
      ocaml
      dune_3

      # php 🐘 !!
      php
      phpPackages.composer

      # python 🐍 !!
      uv
      kaggle
      jupyter

      # ruby 💎 !!
      ruby_4_0

      # rust 🦀 !! (nightly toolchain via fenix)
      (inputs.fenix.packages.${system}.latest.withComponents [
        "cargo"
        "clippy"
        "rust-analyzer"
        "rust-src"
        "rustc"
        "rustfmt"
      ])
      # additional amazing rust binaries:
      bacon # bacon: rust background code checker
      cargo-binstall # cargo-binstall: installs prebuilt crate binaries instead of compiling them from source
      cargo-cache # cargo-cache: shows and trims ~/.cargo cache size
      cargo-chef # cargo-chef: caches dependency builds in docker
      cargo-dist # cargo-dist: 📦 shippable application packaging
      cargo-flamegraph # cargo-flamegraph: profiles a binary into a flamegraph
      cargo-generate # cargo-generate: new project from a git template
      cargo-info # cargo-info: shows crate info from crates.io
      cargo-lambda # cargo-lambda: build and deploy aws lambda functions
      cargo-seek # cargo-seek: tui to search, add and install crates
      irust # irust: rust REPL
      rusty-man # rusty-man: reads rustdoc docs in the terminal, like man
      trunk # trunk: builds and serves rust wasm (web assembly) web apps
      wasm-pack # wasm-pack: packages rust wasm (web assembly) for npm / js

      shellcheck # shell 🐚 !!

      # swift 🐦 !!
      swift
      swiftpm

      zig # zig  !!
    ];
  };
}
