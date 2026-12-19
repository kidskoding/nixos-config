if vim.nonnil then vim.F.if_nil = vim.nonnil end

vim.g.mapleader = " "

vim.o.clipboard = "unnamedplus"
vim.o.number = true
vim.o.wrap = true
vim.o.linebreak = true
vim.o.breakindent = true
vim.o.cursorline = true
vim.o.cursorlineopt = "screenline,number"

vim.keymap.set({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "down (screen line)" })
vim.keymap.set({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "up (screen line)" })

vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.tabstop = 4

-- show diagnostics as lines under the cursor's line only
vim.diagnostic.config({ virtual_lines = { current_line = true }, update_in_insert = true })

-- current_line diagnostics render on CursorHold, which waits updatetime (default 4000ms)
vim.o.updatetime = 50

vim.filetype.add({ extension = { mdx = "mdx" } })

if vim.g.neovide then
  vim.g.neovide_padding_top = 3
  vim.g.neovide_padding_bottom = 3
  vim.g.neovide_padding_left = 3
  vim.g.neovide_padding_right = 3
  vim.g.neovide_hide_mouse_when_typing = true
end
