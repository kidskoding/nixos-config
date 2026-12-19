vim.pack.add({ "https://github.com/JetBrains/intellij-lsp.nvim" })

require("intellij-lsp").setup({
  colorscheme = false,
  keymaps = { prefix = "<localleader>" },
  opts = {
    accept_eula = true,
  },

  -- blink.cmp owns the completion menu
  autotrigger = false,
  word_triggers = false,
  completeopt = false,
  enter_accepts_completion = false,
})
