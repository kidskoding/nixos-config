{...}: {
  flake.homeModules.desktop = {
    config,
    lib,
    pkgs,
    ...
  }: {
    home.sessionVariables.BROWSER = "browseros";

    xdg.mimeApps.defaultApplications = lib.genAttrs [
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "text/html"
      "application/xhtml+xml"
      "application/pdf"
    ] (_: "browseros.desktop");

    xdg.configFile."browser-claw/zen-essentials.json".text =
      builtins.toJSON config.programs.zen-browser.profiles.default.pins;

    home.activation.browserosBookmarks = lib.hm.dag.entryAfter ["linkGeneration"] ''
      run ${pkgs.python3}/bin/python3 ${./bookmarks.py} "${config.xdg.configHome}/browser-claw"
    '';
  };
}
