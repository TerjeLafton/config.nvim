{
  description = "Dev environment for my Neovim config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    systems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    devShells = forAllSystems (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        packages = with pkgs; [
          neovim
          git
          curl
          gnutar
          tree-sitter
          gcc
          cargo
          rustc
        ];

        CC = "${pkgs.gcc}/bin/cc";
        CXX = "${pkgs.gcc}/bin/c++";
      };
    });
  };
}
