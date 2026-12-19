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
        # languages
        "angular"
        "astro"
        "comment"
        "csharp"
        "docker-compose"
        "dockerfile"
        "editorconfig"
        "elm"
        "env"
        "fish"
        "git-firefly"
        "graphql"
        "groovy"
        "haskell"
        "html"
        "ini"
        "java"
        "julia"
        "just"
        "kotlin"
        "log"
        "lua"
        "luau"
        "make"
        "mdx"
        "neocmake"
        "nginx"
        "nix"
        "ocaml"
        "perl"
        "php"
        "prisma"
        "proto"
        "rainbow-csv"
        "ruby"
        "scala"
        "scss"
        "sql"
        "svelte"
        "swift"
        "terraform"
        "toml"
        "typst"
        "vue"
        "xml"
        "zig"

        # language servers
        "color-highlight"
        "crates-lsp"
        "golangci-lint"
        "marksman"
        "postgres-language-server"

        # misc
        "discord-presence"
      ];

      # discord-presence: uses this lsp from PATH instead of downloading its own !!
      extraPackages = with pkgs; [
        zed-discord-presence
      ];

      userSettings = {
        buffer_font_family = config.stylix.fonts.monospace.name;
        buffer_font_size = 18;
        buffer_font_features = {
          calt = false;
          liga = false;
          dlig = false;
        };
        terminal.font_features = {
          calt = false;
          liga = false;
          dlig = false;
        };
        ui_font_family = config.stylix.fonts.sansSerif.name;
        ui_font_size = 16;

        vim_mode = true;
        icon_theme = "Flow Deep";

        autosave.after_delay.milliseconds = 1000;
        tabs.file_icons = true;
        markdown_preview.open_markdown_files_in_preview = true;

        project_panel = {
          dock = "left";
          default_width = 320;
          entry_spacing = "comfortable";
          indent_size = 20;
        };
        agent = {
          threads_sidebar.position = "right";
          dock = "right";
          default_width = 320;
          flexible = false;
        };
        git_panel.dock = "left";
        outline_panel.default_width = 240;

        languages = {
          Go.language_servers = ["gopls" "golangci-lint"];
          Nix.language_servers = ["nixd" "color-lsp" "!nil"];
          Proto.language_servers = ["protols" "!buf" "!protobuf-language-server"];
          Python.language_servers = ["ty" "ruff"];
        };
        lsp.golangci-lint.initialization_options.command = ["golangci-lint" "run" "--output.json.path" "stdout" "--show-stats=false" "--output.text.path="];

        agent_servers = {
          claude-acp = {
            type = "registry";
            env.CLAUDE_CODE_EXECUTABLE = lib.getExe agents.claude-code;
          };
          codex-acp.type = "registry";
          cursor.type = "registry";
          gemini.type = "registry";
        };
      };
    };

    # zed cli: nixpkgs ships it as zeditor since zed clashes with another package, so alias it back !!
    programs.fish.shellAliases.zed = "zeditor --existing";

    catppuccin.zed.icons.enable = false;
    stylix.targets.zed = {
      colors.enable = false;
      fonts.enable = false;
    };
  };
}
