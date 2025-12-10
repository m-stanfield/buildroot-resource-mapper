
{
  description = "FHS dev shell (ensure /bin/bash exists)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
  let
    system = "x86_64-linux";
    pkgs = import nixpkgs { inherit system; };
    fhs = pkgs.buildFHSEnv {

     name = "simple-x11-env";
         targetPkgs = pkgs: (with pkgs;
        [
              (lib.hiPrio gcc)
              libxcrypt
              file
              gnumake
              ncurses.dev
              pkg-config
              unzip
              wget
              pkgsCross.aarch64-multiplatform.gccStdenv.cc
        ] ++ pkgs.linux.nativeBuildInputs);
        runScript = "bash";

    };
  in
  {
    devShells.${system}.default = fhs.env;
  };
}

