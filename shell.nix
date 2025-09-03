# shell.nix
let
    nixpkgs = import <nixpkgs> {};
    pkgs = nixpkgs;

    myPackages = import ./default.nix;
in
pkgs.mkShell {
    buildInputs = [
        myPackages.neovim
        myPackages.icat
        pkgs.git
        pkgs.nodejs
        pkgs.tree
        pkgs.unzip
        pkgs.cargo
        pkgs.wl-clipboard
    ];
}
