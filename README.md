<div align="center">

<img src="extras/nixos-catppuccin-logo.png" alt="nixos logo" width="160">

# nixos-config

my nixos config that sets up my entire machine via flakes and home-manager

[![NixOS unstable](https://img.shields.io/badge/NixOS-unstable-5277C3?style=flat-square&logo=nixos&logoColor=white)](https://nixos.org)
[![CI](https://codeberg.org/kidskoding/nixos-config/badges/workflows/ci.yml/badge.svg)](https://codeberg.org/kidskoding/nixos-config/actions)
[![niri](https://img.shields.io/badge/WM-niri-8aadf4?style=flat-square)](https://github.com/YaLTeR/niri)
[![catppuccin macchiato](https://img.shields.io/badge/theme-catppuccin%20macchiato-c6a0f6?style=flat-square)](https://github.com/catppuccin/nix)

![fastfetch](screenshots/thinkpad/1-fetch.png)

</div>

<details>
<summary><b>more screenshots ✨</b></summary>
<br>

| | |
|---|---|
| ![noctalia launcher over nautilus and qimgv](screenshots/thinkpad/2-launcher.png) | ![noctalia control center over zathura and desmos](screenshots/thinkpad/3-control-center.png) |
| launcher | control center |
| ![aoc-tui and advent of code in zen](screenshots/thinkpad/4-aoc.png) | ![math257 notes in zathura and desmos 3d in zen](screenshots/thinkpad/5-math.png) |
| aoc-tui and advent of code | math257 notes and desmos |
| ![obsidian with a mermaid er diagram](screenshots/thinkpad/6-obsidian.png) | ![nautilus and qimgv on the wallpapers folder](screenshots/thinkpad/7-files.png) |
| obsidian | nautilus and qimgv |
| ![dijkstra in neovim next to the cs225 textbook](screenshots/thinkpad/8-code.png) | ![the farmer was replaced](screenshots/thinkpad/9-game.png) |
| neovim and the cs225 textbook | the farmer was replaced |
| ![niri overview](screenshots/thinkpad/10-overview.png) | ![myx and the cs225 textbook in zathura](screenshots/thinkpad/11-textbook-myx.png) |
| overview | myx and the cs225 textbook |

</details>

## contents

- [what's inside](#whats-inside)
- [layout](#layout)
- [rebuilding](#rebuilding)
- [templates](#templates)

## what's inside

| | |
|---|---|
| **compositor** | [niri](https://github.com/YaLTeR/niri) |
| **shell / bar** | [noctalia](https://github.com/noctalia-dev/noctalia) |
| **theme** | [catppuccin/nix](https://github.com/catppuccin/nix) macchiato 🐈, with [stylix](https://github.com/nix-community/stylix) for fonts and the rest |
| **terminal** | ghostty, fish, starship, zellij |
| **editor** | neovim nightly ([kidskoding.nvim](https://codeberg.org/kidskoding/kidskoding.nvim)) and zed |
| **secrets** | [sops-nix](https://github.com/Mic92/sops-nix) 🤫 |
| **disks** | [disko](https://github.com/nix-community/disko) |
| **layout** | [dendritic](https://github.com/mightyiam/dendritic), with [flake-parts](https://github.com/hercules-ci/flake-parts) and [import-tree](https://github.com/vic/import-tree) |

## layout

the config is split by feature. every `.nix` file under
`modules/` loads on its own, and each one adds its settings to a named group,
like `flake.homeModules.dev`. the laptop is just a list of the groups it wants!
to see which group a file belongs to, peek at its first few lines.

```
.
├── configuration.nix   system settings, hostname, hardware bits (nixosModules.base)
├── hardware-configuration.nix, disko.nix   generated hardware and disk layout
├── home.nix            home packages and settings (homeModules.base)
├── modules/
│   ├── base.nix        plugs configuration.nix and home.nix into base, lists the laptop's groups
│   ├── dev.nix, stylix.nix, …    one-file features
│   ├── niri/, shell/, git/, …    bigger features: default.nix plus helper files
│   └── settings.nix    nix settings and binary caches
├── templates/          flake templates for new projects
└── scripts/            rebuild helpers
```

### home groups

| group | what's in it |
|---|---|
| `base` | shell, git, cli tools, theme |
| `dev` | every language, neovim (or `dev-core` plus `dev-rust`, `dev-web`, …) |
| `agents` | coding agents and their config |
| `desktop`, `niri` | gui apps, fonts, compositor, clipboard |

### where to edit

| to change… | edit |
|---|---|
| a plain package or on/off program | `home.nix` |
| a tool with its own settings | the file for its group |
| a binary cache, so packages download prebuilt instead of compiling | `modules/settings.nix` |
| which groups the laptop gets | the `modules` list in `modules/base.nix` |

## rebuilding

`rebuild.sh` formats the nix files you changed and switches to the new system.
if the switch works, it commits and pushes too:

```sh
~/nixos/scripts/rebuild.sh
```

the `rebuild` fish alias runs it, and every rebuild also pushes neovim config
changes over to [kidskoding.nvim](https://codeberg.org/kidskoding/kidskoding.nvim).

ci checks formatting with alejandra and taplo, then evaluates the thinkpad.

## templates

starting points for new projects! each one builds the project with nix
straight from its lockfile.

| template | builds with | lockfile |
|---|---|---|
| `bun` | bun2nix | `bun.lock` |
| `elm` | elm2nix | `elm.json` |
| `go` | gomod2nix | `go.sum` |
| `gradle` | gradle2nix | `gradle.lock` |
| `pnpm` | pnpm | `pnpm-lock.yaml` |
| `python` | uv2nix | `uv.lock` |
| `rails` | bundix + devenv (postgres) | `Gemfile.lock` |
| `rust` | crane | `Cargo.lock` |
| `zig` | zig2nix | `build.zig.zon` |

```sh
nix flake init -t git+https://codeberg.org/kidskoding/nixos-config#rust
direnv allow
```
