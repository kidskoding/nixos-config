{...}: {
  flake.homeModules.dev-core = {pkgs, ...}: {
    programs.emacs = {
      enable = true;
      package = pkgs.emacs-pgtk;
    };
  };
}
