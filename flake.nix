{
  description = "Jekyll dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        # ruby enthält bundler; gcc/make für Gems mit nativen Extensions
        packages = with pkgs; [ ruby gcc gnumake pkg-config ];

        shellHook = ''
          export BUNDLE_PATH="$PWD/vendor/bundle"
        '';
      };
    };
}{
  description = "Jekyll dev shell";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        # ruby enthält bundler; gcc/make für Gems mit nativen Extensions
        packages = with pkgs; [ ruby gcc gnumake pkg-config ];

        shellHook = ''
          export BUNDLE_PATH="$PWD/vendor/bundle"
        '';
      };
    };
}
