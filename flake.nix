{
  description = "SICvm website development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.mkShell {
            packages = [
              pkgs.miniserve
              pkgs.prettier
            ];

            shellHook = ''
              echo "SICvm website dev shell"
              echo "  serve  — start local server on http://localhost:8080"
              echo "  fmt    — format all HTML, CSS, JS with prettier"
              alias serve='miniserve --index index.html -p 8080 .'
              alias fmt='prettier --write "**/*.{html,css,js}"'
            '';
          };
        });
    };
}
