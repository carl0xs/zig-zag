{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };

        zigCmd = pkgs.writeShellApplication {
          name = "zig";
          runtimeInputs = [ pkgs.zig ];
          text = ''
            set -e

            if [ "$1" = "clean" ]; then
              rm -rf zig-cache zig-out
              exit 0
            fi

            if [ -z "$1" ]; then
              echo "Usage:"
              echo "  nix run .#zig -- path/to/file.zig"
              echo "  nix run .#zig -- clean"
              exit 1
            fi

            FILE="$1"

            if [ ! -f "$FILE" ]; then
              echo "File not found: $FILE"
              exit 1
            fi

            NAME="$(basename "$FILE" .zig)"
            OUT="zig-out/$NAME"

            mkdir -p zig-out

            zig build-exe "$FILE" -femit-bin="$OUT"

            echo "Running $OUT"
            exec "$OUT"
          '';
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [ zig ];
        };

        apps.zig = {
          type = "app";
          program = "${zigCmd}/bin/zig";
        };
      }
    );
}
