{...}: {
  flake.homeModules.dev = {pkgs, ...}: {
    home.packages = with pkgs; [
      alejandra # alejandra: nix formatter
      elmPackages.elm-format # elm-format: elm formatter
      fnlfmt # fnlfmt: fennel formatter
      ocamlformat # ocamlformat: ocaml formatter
      prettier # prettier: web formatter (js, ts, css, html, json, markdown, yaml)
      ruff # ruff: python linter and formatter
      shfmt # shfmt: shell script formatter (bash, sh)
      stylua # stylua: lua formatter
      typstyle # typstyle: typst formatter
    ];
  };
}
