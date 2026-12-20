{...}: {
  flake.templates = {
    bun = {
      path = ../templates/bun;
      description = "bun project built from bun.lock (bun2nix)";
    };

    elm = {
      path = ../templates/elm;
      description = "elm project built from elm.json (elm2nix)";
    };

    go = {
      path = ../templates/go;
      description = "go project built from go.sum (gomod2nix)";
    };

    gradle = {
      path = ../templates/gradle;
      description = "gradle project built from gradle.lock (gradle2nix)";
    };

    pnpm = {
      path = ../templates/pnpm;
      description = "pnpm project built from pnpm-lock.yaml (pnpm2nix)";
    };

    python = {
      path = ../templates/python;
      description = "python project built from uv.lock (uv2nix)";
    };

    rails = {
      path = ../templates/rails;
      description = "rails + postgres project built from Gemfile.lock (bundix, devenv)";
    };

    rust = {
      path = ../templates/rust;
      description = "rust project built from Cargo.lock (crane)";
    };

    zig = {
      path = ../templates/zig;
      description = "zig project built from build.zig.zon (zig2nix)";
    };
  };
}
