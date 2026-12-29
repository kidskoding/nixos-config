local function gh(repo) return "https://github.com/" .. repo end

-- treesitter: recompile parsers after it updates !!
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then vim.cmd("TSUpdate") end
  end,
})

vim.pack.add({
  -- catppuccin for neovim 😸 !!!
  { src = gh("catppuccin/nvim"), name = "catppuccin" },

  -- ui
  gh("akinsho/bufferline.nvim"),
  gh("nvim-lualine/lualine.nvim"),
  gh("brenoprata10/nvim-highlight-colors"),
  gh("nvim-tree/nvim-web-devicons"),
  gh("folke/which-key.nvim"),

  -- lsp, treesitter, completion, format
  { src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
  gh("stevearc/conform.nvim"),
  gh("rafamadriz/friendly-snippets"),
  gh("neovim/nvim-lspconfig"),
  { src = gh("nvim-treesitter/nvim-treesitter"), version = "main" },
  gh("nvim-treesitter/nvim-treesitter-context"),
  gh("folke/trouble.nvim"),

  -- editor
  gh("okuuva/auto-save.nvim"),
  gh("NMAC427/guess-indent.nvim"),
  { src = gh("ThePrimeagen/harpoon"), version = "harpoon2" },
  gh("windwp/nvim-autopairs"),
  gh("kylechui/nvim-surround"),
  gh("stevearc/oil.nvim"),
  gh("nvim-lua/plenary.nvim"),
  gh("mechatroner/rainbow_csv"),
  gh("MeanderingProgrammer/render-markdown.nvim"),
  gh("folke/snacks.nvim"),

  -- git
  gh("lewis6991/gitsigns.nvim"),
  gh("folke/persistence.nvim"),
  gh("folke/todo-comments.nvim"),

  -- languages
  gh("saecki/crates.nvim"),
  "https://codeberg.org/mfussenegger/nvim-dap",
  { src = gh("obsidian-nvim/obsidian.nvim"), version = vim.version.range("*") },
  gh("mrcjkb/rustaceanvim"),
  gh("chomosuke/typst-preview.nvim"),

  -- test
  gh("nvim-neotest/neotest"),
  gh("fredrikaverpil/neotest-golang"),
  gh("nvim-neotest/neotest-python"),
  gh("lawrence-laz/neotest-zig"),
  gh("leoluz/nvim-dap-go"),
  gh("nvim-neotest/nvim-nio"),

  -- database
  gh("tpope/vim-dadbod"),
  gh("kristijanhusak/vim-dadbod-completion"),
  gh("kristijanhusak/vim-dadbod-ui"),

  -- ai / misc
  gh("coder/claudecode.nvim"),
  gh("vyfor/cord.nvim"),
  gh("folke/sidekick.nvim"),
}, { confirm = false })
