# neovim-nightly.nix
{
	stdenv,
	fetchzip,
}:

stdenv.mkDerivation {
	pname = "neovim";
	version = "nightly";

	src = fetchzip {
		url = "https://github.com/neovim/neovim/releases/download/nightly/nvim-linux-x86_64.tar.gz";
		sha256 = "sha256-8qOwpA5NlmeMO5kl/dSP1wQB4Wuy2LvMxWxL5gba83o=";
	};

	installPhase = ''
		runHook preInstall
		mkdir -p $out
		cp -r . $out/
		runHook postInstall
	'';
}
