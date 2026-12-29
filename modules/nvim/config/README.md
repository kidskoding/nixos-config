# kidskoding.nvim

a minimal Neovim config written in Lua!

plugins are managed by Neovim's built-in `vim.pack`, which are listed in `lua/config/pack.lua`!

![editing snacks.lua with the file explorer open, catppuccin macchiato](screenshots/editor.png)

![fuzzy finding files with a live preview](screenshots/picker.png)

## Install

this config is part of my [nixos config](https://codeberg.org/kidskoding/nixos-config): neovim, language servers, and formatters all come from there!

to use it elsewhere, clone it into `~/.config/nvim` and open neovim with `nvim`: all my plugins will install on the first launch !! 

you'll need: 
- Neovim nightly
- `git`
- `curl`
- `tar`
- a C compiler
- the `tree-sitter` CLI
- a Nerd Font (for icons): download and install [here!](https://www.nerdfonts.com/font-downloads)
- `ripgrep`: search for words and todos across your project!
- `fd`: search for files in the snacks explorer
- `lazygit`: open lazygit inside neovim with `<leader>gz` (via snacks.nvim)
- `gh` (GitHub CLI): browse GitHub issues and pull requests
- `bacon`: run ([bacon](https://github.com/canop/bacon)) directly inside neovim with `<leader>rb`
- `claude`: use Claude Code inside neovim (via claudecode.nvim)
- `copilot-language-server`: get suggestions for your next edit from GitHub Copilot
- `tinymist` and `websocat`: preview typst documents live!

update plugins with `:packupdate`, then commit `nvim-pack-lock.json` !!

