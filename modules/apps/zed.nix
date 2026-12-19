{inputs, ...}: {
  flake.homeModules.desktop = {
    config,
    lib,
    pkgs,
    ...
  }: let
    agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    home.packages = [
      (pkgs.writeShellApplication {
        name = "flow-icons-zed";
        runtimeInputs = with pkgs; [
          git
          nodejs
        ];
        text = builtins.readFile ../../scripts/flow-icons-zed.sh;
      })
    ];

    programs.zed-editor = {
      enable = true;
      extensions = [
        "comment"
        "crates-lsp"
        "csharp"
        "discord-presence"
        "dockerfile"
        "elm"
        "fish"
        "git-firefly"
        "graphql"
        "html"
        "java"
        "julia"
        "kotlin"
        "lua"
        "make"
        "marksman"
        "mdx"
        "neocmake"
        "nix"
        "ocaml"
        "php"
        "rainbow-csv"
        "ruby"
        "ruff"
        "scala"
        "scss"
        "sql"
        "svelte"
        "swift"
        "terraform"
        "toml"
        "ty"
        "typst"
        "vue"
        "zig"
      ];

      # discord-presence uses this lsp from PATH instead of downloading its own
      extraPackages = [pkgs.zed-discord-presence];

      userSettings = {
        buffer_font_family = config.stylix.fonts.monospace.name;
        buffer_font_size = 18;
        ui_font_family = config.stylix.fonts.sansSerif.name;
        ui_font_size = 16;

        vim_mode = true;
        icon_theme = "Flow Deep";

        autosave.after_delay.milliseconds = 1000;
        tabs.file_icons = true;

        project_panel = {
          dock = "left";
          default_width = 240;
          entry_spacing = "comfortable";
          indent_size = 20;
        };
        agent = {
          threads_sidebar.position = "right";
          dock = "right";
        };
        git_panel.dock = "left";
        outline_panel.default_width = 240;

        languages.Nix.language_servers = ["nixd" "!nil"];

        agent_servers = {
          "Claude Code" = {
            type = "custom";
            command = lib.getExe agents.claude-agent-acp;
          };
          Codex = {
            type = "custom";
            command = lib.getExe agents.codex-acp;
          };
          Cursor = {
            type = "custom";
            command = lib.getExe agents.cursor-agent;
            args = ["acp"];
          };
        };
      };
    };

    # nixpkgs ships the cli as zeditor, since zed clashes with another package in nixpkgs
    programs.fish.shellAliases.zed = "zeditor --existing";

    catppuccin.zed.icons.enable = false;
    stylix.targets.zed = {
      colors.enable = false;
      fonts.enable = false;
    };
  };
}
