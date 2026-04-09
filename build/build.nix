let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in

pkgs.stdenv.mkDerivation {
    name = "run";
    src = ../main.c;
    nativeBuildInputs = [pkgs.clang pkgs.gdb pkgs.gnumake];
    buildInputs = [
        pkgs.raylib
        /*pkgs.libx11 pkgs.xorgproto pkgs.libxcursor pkgs.libxrandr pkgs.libxext pkgs.libxi*/
        /*pkgs.mesa pkgs.libGL pkgs.mesa-gl-headers*/
    ];
    dontUnpack = true;
    buildPhase = ''
        make
    '';
    /*
    installPhase = ''
        mkdir -p $out/bin
        cp run $out/bin
    '';
    */
}
