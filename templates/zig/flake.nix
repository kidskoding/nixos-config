{
  description = "zig project built from build.zig.zon";

  inputs.zig2nix.url = "github:Cloudef/zig2nix";

  outputs = {zig2nix, ...}: let
    system = "x86_64-linux";
    env = zig2nix.outputs.zig-env.${system} {};
  in {
    packages.${system}.default = env.package {
      src = env.pkgs.lib.cleanSource ./.;
    };

    devShells.${system}.default = env.mkShell {
      shellHook = ''
        [ -f build.zig ] || zig init

        if [ ! -f build.zig.zon2json-lock ] || [ build.zig.zon -nt build.zig.zon2json-lock ]; then
          zig2nix zon2lock build.zig.zon
          git add -N build.zig.zon2json-lock
        fi
      '';
    };
  };
}
