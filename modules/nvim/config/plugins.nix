vimPlugins:
with vimPlugins; [
  # themes: lua/config/themes picks one by $NVIM_THEME
  catppuccin-nvim
  gruvbox-nvim

  # ui
  bufferline-nvim
  lualine-nvim
  nvim-highlight-colors
  nvim-web-devicons
  which-key-nvim

  # lsp, treesitter, completion, format
  blink-cmp
  conform-nvim
  friendly-snippets
  nvim-lspconfig
  (nvim-treesitter.withPlugins (p:
    with p; [
      bash
      c
      c_sharp
      cmake
      cpp
      css
      dockerfile
      elm
      fennel
      fish
      gitcommit
      gitignore
      go
      graphql
      hcl
      html
      java
      javascript
      json
      julia
      kotlin
      make
      nix
      ocaml
      php
      python
      regex
      ruby
      rust
      scala
      scss
      sql
      svelte
      swift
      terraform
      toml
      tsx
      typescript
      typst
      vue
      yaml
      zig
    ]))
  nvim-treesitter-context
  trouble-nvim

  # editor
  auto-save-nvim
  guess-indent-nvim
  harpoon2
  nvim-autopairs
  nvim-surround
  oil-nvim
  plenary-nvim
  rainbow_csv
  render-markdown-nvim
  snacks-nvim

  # git
  gitsigns-nvim
  persistence-nvim
  todo-comments-nvim

  # languages
  crates-nvim
  obsidian-nvim
  rustaceanvim
  typst-preview-nvim

  # test
  neotest
  neotest-golang
  neotest-python
  nvim-nio

  # database
  vim-dadbod
  vim-dadbod-completion
  vim-dadbod-ui

  # ai, misc
  claudecode-nvim
  cord-nvim
  sidekick-nvim
]
