pkgs:
with pkgs; [
  # plugin downloads, pickers
  curl
  git
  ripgrep
  fd

  # plugin tools
  difftastic
  gh
  lazygit
  websocat

  # formatters
  alejandra
  ruff
  stylua
  typstyle

  # lsps
  clang-tools
  dockerfile-language-server
  elmPackages.elm-language-server
  fish-lsp
  golangci-lint
  golangci-lint-langserver
  gopls
  graphql-language-service-cli
  haskell-language-server
  intelephense
  # jdt-language-server
  (julia.withPackages ["LanguageServer"])
  just-lsp
  # kotlin-language-server
  lemminx
  lua-language-server
  luau-lsp
  marksman
  mdx-language-server
  metals
  nginx-language-server
  nixd
  ocamlPackages.ocaml-lsp
  omnisharp-roslyn
  postgres-language-server
  protols
  ruby-lsp
  rust-analyzer
  sourcekit-lsp
  sqls
  taplo
  terraform-ls
  tinymist
  ty
  typescript
  vscode-langservers-extracted
  yaml-language-server
  zls
]
