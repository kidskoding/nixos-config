{inputs, ...}: {
  flake.homeModules.desktop = {pkgs, ...}: {
    home.packages = [inputs.browseros.packages.${pkgs.stdenv.hostPlatform.system}.default];
    home.sessionVariables.BROWSER = "browseros";

    xdg.mimeApps.defaultApplications = {
      "x-scheme-handler/http" = "browseros.desktop";
      "x-scheme-handler/https" = "browseros.desktop";
      "text/html" = "browseros.desktop";
      "application/xhtml+xml" = "browseros.desktop";
      "application/pdf" = "browseros.desktop";
    };
  };
}
