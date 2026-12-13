{...}: {
  flake.homeModules.base = {
    config,
    pkgs,
    ...
  }: let
    colors = config.lib.stylix.colors.withHashtag;
    status = config.programs.git.settings.color.fileStatus;
  in {
    programs.difftastic = {
      enable = true;
      git.enable = true;
    };

    programs.gh = {
      enable = true;
      gitCredentialHelper.enable = true;

      extensions = with pkgs; [
        gh-stack
      ];
    };

    programs.git = {
      enable = true;

      signing = {
        format = "ssh";
        key = "~/.ssh/id_ed25519.pub";
        signByDefault = true;
      };

      settings = {
        user = {
          name = "Anirudh Konidala";
          email = "anirudhkonidala@gmail.com";
        };

        core.editor = "nvim";
        init.defaultBranch = "master";
        advice.defaultBranchName = false;

        alias = {
          dlog = "!GIT_EXTERNAL_DIFF=difft git log --ext-diff -p";
          dshow = "!GIT_EXTERNAL_DIFF=difft git show --ext-diff";
        };

        color = {
          fileStatus = {
            added = colors.base0B;
            removed = colors.base08;
            modified = colors.base0A;
            untracked = colors.base0C;
            renamed = colors.base0E;
            ignored = colors.base04;
          };

          diff = {
            new = status.added;
            old = status.removed;
          };

          status = {
            added = status.added;
            changed = status.modified;
            untracked = status.untracked;
          };
        };

        push.autoSetupRemote = true;
        pull.rebase = true;
        fetch.prune = true;

        rebase = {
          autoStash = true;
          missingCommitsCheck = "warn";
        };
      };

      ignores = [
        # symlink when building to /nix/store
        "result"
        "result-*"

        # direnv and devenv
        ".direnv"
        ".devenv"
      ];
    };
  };
}
