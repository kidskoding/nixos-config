vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = { userThirdParty = { vim.fn.expand("~/.local/share/luals-addons") } },
    },
  },
})

vim.lsp.config("ruff", {
  init_options = {
    settings = { showSyntaxErrors = false, lint = { ignore = { "F821", "F841" } } },
  },
  on_attach = function(client)
    client.server_capabilities.diagnosticProvider = false
    client.server_capabilities.hoverProvider = false
  end,
})

vim.lsp.config("tinymist", {
  settings = {
    formatterMode = "typstyle",
    lint = { enabled = true, when = "onSave" },
  },
})

vim.lsp.config("mdx_analyzer", {
  cmd = { "mdx-language-server", "--stdio" },
  filetypes = { "mdx" },
  init_options = { typescript = { tsdk = vim.env.TSDK } },
})

vim.lsp.config("marksman", { filetypes = { "markdown", "mdx" } })
vim.lsp.config("sourcekit", { filetypes = { "swift" } })

-- rust_analyzer is handled by rustaceanvim
vim.lsp.enable({
  "clangd",
  "copilot",
  "cssls",
  "dockerls",
  "elmls",
  "eslint",
  "fish_lsp",
  "golangci_lint_ls",
  "gopls",
  "graphql",
  "hls",
  "html",
  "intelephense",
  "jdtls",
  "jsonls",
  "julials",
  "just",
  "kotlin_language_server",
  "lemminx",
  "lua_ls",
  "luau_lsp",
  "marksman",
  "mdx_analyzer",
  "metals",
  "nginx_language_server",
  "nixd",
  "ocamllsp",
  "omnisharp",
  "postgres_lsp",
  "protols",
  "ruby_lsp",
  "ruff",
  "sourcekit",
  "sqls",
  "taplo",
  "terraformls",
  "tinymist",
  "tsc",
  "ty",
  "yamlls",
  "zls",
})

require("trouble").setup({ modes = { diagnostics = { auto_close = true } } })

local function map(key, cmd, desc) vim.keymap.set("n", key, "<cmd>Trouble " .. cmd .. "<CR>", { desc = desc }) end

map("<leader>cd", "diagnostics toggle filter.buf=0", "buffer diagnostics")
map("<leader>cs", "symbols toggle focus=false", "symbols")
map("<leader>cl", "lsp toggle focus=false win.position=right", "lsp definitions / references")

map("<leader>xq", "qflist toggle", "quickfix list")
map("<leader>xl", "loclist toggle", "location list")

-- snacks loads later; resolve picker at keypress time
vim.keymap.set("n", "gd", function() require("snacks").picker.lsp_definitions() end, { desc = "go to definition" })
vim.keymap.set("n", "grr", function() require("snacks").picker.lsp_references() end, { desc = "references" })
