{...}: {
  flake.homeModules.dev = {pkgs, ...}: {
    home.packages = with pkgs; [
      astro-language-server # astro-language-server: astro
      autotools-language-server # autotools-language-server: autoconf, automake and makefiles
      color-lsp # color-lsp: shows color swatches for hex / rgb / hsl codes in any file
      copilot-language-server # copilot-language-server: copilot edit suggestions
      docker-compose-language-service # docker-compose-language-service: docker compose files
      dockerfile-language-server # dockerfile-language-server: dockerfiles
      elmPackages.elm-language-server # elm-language-server: elm
      fennel-ls # fennel-ls: fennel
      fish-lsp # fish-lsp: fish shell scripts
      golangci-lint-langserver # golangci-lint-langserver: shows golangci-lint warnings in the editor
      gopls # gopls: go
      graphql-language-service-cli # graphql-language-service-cli: graphql
      haskell-language-server # haskell-language-server: haskell
      intelephense # intelephense: php
      jdt-language-server # jdt-language-server: java (eclipse jdtls)
      just-lsp # just-lsp: justfiles
      kotlin-language-server # kotlin-language-server: kotlin
      lemminx # lemminx: xml
      lua-language-server # lua-language-server: lua
      luau-lsp # luau-lsp: luau (roblox lua)
      marksman # marksman: markdown
      mdx-language-server # mdx-language-server: mdx (markdown + jsx)
      metals # metals: scala
      neocmakelsp # neocmakelsp: cmake
      nginx-language-server # nginx-language-server: nginx config
      nixd # nixd: nix
      ocamlPackages.ocaml-lsp # ocaml-lsp: ocaml
      omnisharp-roslyn # omnisharp-roslyn: c#
      postgres-language-server # postgres-language-server: postgres sql
      protols # protols: protobuf (.proto)
      rubyPackages_4_0.ruby-lsp # ruby-lsp: ruby
      sourcekit-lsp # sourcekit-lsp: swift
      sqls # sqls: sql
      syntaqlite # syntaqlite: sqlite sql
      taplo # taplo: toml
      terraform-ls # terraform-ls: terraform
      tinymist # tinymist: typst
      ty # ty: python (type checker)
      vscode-langservers-extracted # vscode-langservers-extracted: html, css, json and eslint
      yaml-language-server # yaml-language-server: yaml
      zls # zls: zig
    ];
  };
}
