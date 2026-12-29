{...}: {
  flake.homeModules.base = {
    catppuccin.starship.enable = true;

    programs.starship = {
      enable = true;

      settings = {
        format = "$os$all";
        battery.disabled = true;

        character = {
          success_symbol = "[▶](bold green)";
          error_symbol = "[▶](bold red)";
        };

        os = {
          disabled = false;
          format = "[$symbol]($style)";
          style = "bold blue";
          symbols.NixOS = " ";
        };

        username = {
          show_always = true;
          format = "[$user]($style)";
        };

        hostname = {
          ssh_only = true;
          format = "[@$hostname]($style)";
          ssh_symbol = " ";
        };

        directory = {
          truncation_length = 3;
          format = " in [$path]($style) ";
          read_only = "󰌾";
        };

        aws.symbol = " ";
        azure = {
          disabled = false;
          symbol = " ";
        };
        buf.symbol = " ";
        bun.symbol = " ";
        c = {
          symbol = " ";
          detect_extensions = ["c"];
        };
        cpp = {
          disabled = false;
          symbol = " ";
          detect_files = ["compile_commands.json"];
        };
        cmake.symbol = " ";
        conda.symbol = " ";
        crystal.symbol = " ";
        dart.symbol = " ";
        deno.symbol = " ";
        docker_context.symbol = " ";
        elixir.symbol = " ";
        elm.symbol = " ";
        fennel.symbol = " ";
        fossil_branch.symbol = " ";
        gcloud = {
          disabled = true;
          symbol = " ";
        };
        git_branch.symbol = " ";
        git_commit.tag_symbol = "  ";
        golang.symbol = " ";
        guix_shell.symbol = " ";
        haskell.symbol = " ";
        haxe.symbol = " ";
        hg_branch.symbol = " ";
        java.symbol = " ";
        julia.symbol = " ";
        kotlin.symbol = " ";
        lua.symbol = " ";
        custom.make = {
          detect_files = ["Makefile" "makefile" "GNUmakefile"];
          command = "make --version | head -n1 | cut -d' ' -f3";
          symbol = " ";
          format = "via [$symbol(v$output )]($style)";
        };
        memory_usage.symbol = "󰍛 ";
        meson.symbol = "󰔷 ";
        nim.symbol = "󰆥 ";
        nix_shell.symbol = " ";
        nodejs.symbol = " ";
        ocaml.symbol = " ";
        package.symbol = "󰏗 ";
        perl.symbol = " ";
        php.symbol = " ";
        pijul_channel.symbol = " ";
        pixi.symbol = "󰏗 ";
        python.symbol = " ";
        rlang.symbol = "󰟔 ";
        ruby.symbol = " ";
        rust.symbol = " ";
        scala.symbol = " ";
        swift.symbol = " ";
        zig.symbol = " ";
        gradle.symbol = " ";
      };
    };
  };
}
