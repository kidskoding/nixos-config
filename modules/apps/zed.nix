{inputs, ...}: {
  flake.homeModules.desktop = {
    lib,
    pkgs,
    ...
  }: let
    agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    home.packages = [
      (pkgs.writeShellApplication {
        name = "flow-icons-zed";
        runtimeInputs = [pkgs.git pkgs.nodejs];
        text = builtins.readFile ../../scripts/flow-icons-zed.sh;
      })
    ];

    programs.zed-editor = {
      enable = true;
      extensions = [
        "csharp"
        "dockerfile"
        "elm"
        "fish"
        "graphql"
        "html"
        "java"
        "julia"
        "kotlin"
        "lua"
        "marksman"
        "mdx"
        "nix"
        "ocaml"
        "php"
        "ruby"
        "ruff"
        "scala"
        "sql"
        "swift"
        "terraform"
        "toml"
        "ty"
        "typst"
        "zig"
      ];

      userSettings = {
        vim_mode = true;
        icon_theme = "Flow Deep";

        project_panel.dock = "left";
        agent.threads_sidebar.position = "right";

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
    stylix.targets.zed.colors.enable = false;
  };
}
