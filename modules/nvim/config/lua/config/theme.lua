-- catppuccin version kept in theme_catppuccin.lua
local style = "moon"

require("tokyonight").setup({
  style = style,
  styles = { comments = { italic = false }, keywords = { italic = false } },

  on_highlights = function(hl, c)
    hl.WinSeparator = { fg = c.bg, bg = c.bg }

    -- treesitter: brackets and delimiters in plain fg
    hl["@punctuation.bracket"] = { fg = c.fg }
    hl["@punctuation.delimiter"] = { fg = c.fg }

    -- trouble: match editor background
    hl.TroubleNormal = { link = "Normal" }
    hl.TroubleNormalNC = { link = "Normal" }

    -- gitsigns: untracked in teal
    hl.GitSignsUntracked = { fg = c.teal }

    -- snacks dashboard menu: neutral so ferris stands out
    hl.SnacksDashboardIcon = { fg = c.blue }
    hl.SnacksDashboardDesc = { fg = c.blue }
    hl.SnacksDashboardKey = { fg = c.fg }
    hl.SnacksDashboardDir = { fg = c.dark5 }
    hl.SnacksDashboardTitle = { fg = c.dark5 }
    hl.SnacksDashboardFerris = { fg = c.orange }
    hl.SnacksDashboardFerrisAlt = { fg = c.fg }
    hl.SnacksDashboardVersion = { fg = c.dark3 }

    -- snacks picker title toggles as badges
    hl.SnacksPickerToggle = { fg = c.blue, bg = c.fg_gutter, bold = true }
  end,
})

vim.cmd.colorscheme("tokyonight")
local c = require("tokyonight.colors").setup({ style = style })
local lualine = require("lualine.themes.tokyonight-" .. style)
-- catppuccin key names, read by plugins/ui.lua
local palette = { mantle = c.bg_dark, base = c.bg, surface0 = c.bg_highlight, overlay2 = c.dark5, text = c.fg }
return { lualine = lualine, muted = c.fg_dark, palette = palette }
