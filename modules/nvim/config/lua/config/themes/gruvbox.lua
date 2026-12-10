local gruvbox = require("gruvbox")
local c = gruvbox.palette

gruvbox.setup({
  italic = { strings = false, emphasis = false, comments = false, operators = false, folds = false },

  overrides = {
    WinSeparator = { fg = c.dark0, bg = c.dark0 },

    -- treesitter: brackets and delimiters in plain fg
    ["@punctuation.bracket"] = { fg = c.light1 },
    ["@punctuation.delimiter"] = { fg = c.light1 },

    -- trouble: match editor background
    TroubleNormal = { link = "Normal" },
    TroubleNormalNC = { link = "Normal" },

    -- gitsigns: untracked in aqua
    GitSignsUntracked = { fg = c.bright_aqua },

    -- snacks dashboard menu: neutral so ferris stands out
    SnacksDashboardIcon = { fg = c.bright_blue },
    SnacksDashboardDesc = { fg = c.bright_blue },
    SnacksDashboardKey = { fg = c.light1 },
    SnacksDashboardDir = { fg = c.gray },
    SnacksDashboardTitle = { fg = c.gray },
    SnacksDashboardFerris = { fg = c.bright_orange },
    SnacksDashboardFerrisAlt = { fg = c.light1 },
    SnacksDashboardVersion = { fg = c.dark3 },

    -- snacks picker title toggles as badges
    SnacksPickerToggle = { fg = c.bright_blue, bg = c.dark2, bold = true },
  },
})

vim.o.background = "dark"
vim.cmd.colorscheme("gruvbox")

-- catppuccin names: ui.lua reads the palette by them
local palette = { mantle = c.dark0_hard, base = c.dark0, surface0 = c.dark1, overlay2 = c.light4, text = c.light1 }
return { lualine = require("lualine.themes.gruvbox_dark"), muted = c.light4, palette = palette }
