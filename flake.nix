{
  description: "A C++ OpenGL development environment with GLFW and GLAD";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, utils }:
    utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        
        scop = pkgs.stdenv.mkDerivation {
          pname = "scop";
          version = "1.0.0";
          src = ./.;

          nativeBuildInputs = with pkgs; [
            cmake
            pkg-config
            python3
          ];

          buildInputs = with pkgs; [
            glfw
            libGL
            xorg.libX11
            xorg.libXrandr
            xorg.libXinerama
            xorg.libXcursor
            xorg.libXi
            xorg.libXext
            wayland
            libxkbcommon
          ];

          cmakeFlags = [
            "-DCMAKE_BUILD_TYPE=Release"
          ];
        };
      in
      {
        packages.default = scop;
        apps.default = utils.lib.mkApp { drv = scop; };

        devShells.default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            cmake
            pkg-config
            python3
            gdb
          ];

          buildInputs = with pkgs; [
            glfw
            libGL
            xorg.libX11
            xorg.libXrandr
            xorg.libXinerama
            xorg.libXcursor
            xorg.libXi
            xorg.libXext
            wayland
            libxkbcommon
          ];

          shellHook = ''
            echo "OpenGL Development Environment Loaded"
            export LD_LIBRARY_PATH=${pkgs.libGL}/lib:${pkgs.lib.makeLibraryPath (with pkgs; [ libGL xorg.libX11 xorg.libXrandr xorg.libXinerama xorg.libXcursor xorg.libXi xorg.libXext wayland libxkbcommon ])}:$LD_LIBRARY_PATH
            echo "Run 'cmake -B build' and 'cmake --build build' to get started."
          '';
        };
      });
}
