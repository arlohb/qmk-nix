{
  description = "An empty flake with a devShell and direnv";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages."${system}";

        my-qmk = pkgs.writeShellScriptBin "qmk" ''
          ${pkgs.qmk}/bin/qmk --config-file "/home/arlo/code/qmk/qmk.ini" "$@"
        '';
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            my-qmk

            inotify-tools
          ];
        };
      }
    );
}
