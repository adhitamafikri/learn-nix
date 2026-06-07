let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-24.05";
  pkgs = import nixpkgs { config = {}; ovelays = []; };
in

pkgs.mkShellNoCC {
  packages = with pkgs; [
    cowsay
    lolcat
  ];

  FE_APP_HOST = "http://kozystay.local";
	FE_APP_PORT = 4008;
	BE_APP_HOST = "http://api.kozy.local";
	BE_APP_PORT = 8080;

	GREETING = "This is the greeting from the shell.nix file";
	
	shellHook = ''
		echo $GREETING | cowsay | lolcat
	'';
}
