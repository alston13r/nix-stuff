# default.nix
let
	nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
	pkgs = import nixpkgs { config = {}; overlays = []; };
in
{
	# hello = pkgs.callPackage ./pkgs/hello.nix {};
	icat = pkgs.callPackage ./pkgs/icat.nix {};
    neovim = pkgs.callPackage ./pkgs/neovim-nightly.nix {};
}
