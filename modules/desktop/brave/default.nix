{...}: {
  flake.homeModules.desktop = {
    config,
    lib,
    pkgs,
    ...
  }: {
    programs.brave = {
      enable = true;
      extensions = [
        {id = "ddkjiahejlhfcafbddmgiahcphecmpfh";} # uBlock Origin Lite
        {id = "fmkadmapgofadopljbjfkapdkoienihi";} # React Developer Tools
      ];
    };
    home.sessionVariables.BROWSER = "brave";

    xdg.mimeApps.defaultApplications = lib.genAttrs [
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "text/html"
      "application/xhtml+xml"
      "application/pdf"
    ] (_: "brave-browser.desktop");

    xdg.configFile."BraveSoftware/Brave-Browser/zen-essentials.json".text =
      builtins.toJSON config.programs.zen-browser.profiles.default.pins;

    home.activation.braveBookmarks = lib.hm.dag.entryAfter ["linkGeneration"] ''
      run ${pkgs.python3}/bin/python3 ${./bookmarks.py} "${config.xdg.configHome}/BraveSoftware/Brave-Browser"
    '';
  };
}
