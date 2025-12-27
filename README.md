# CMake GLFW OpenGL Template

A lightweight, modern C++23 template for OpenGL projects using GLFW, GLAD, and CMake. This template uses `FetchContent` to automatically manage dependencies, making it easy to get started without manually installing libraries.

## Features

- **CMake-native**: Cross-platform build system.
- **Dependency Management**: Uses `FetchContent` for:
  - [GLFW](https://github.com/glfw/glfw) (Windowing and Input)
  - [GLAD](https://github.com/Dav1dde/glad) (OpenGL Loader)
  - [linmath.h](https://github.com/datenwolf/linmath.h) (Lightweight math library)
- **C++23**: Configured for the latest C++ standard.
- **Modern OpenGL**: Sets up a 3.3+ Core Profile context.
- **Cross-Platform**: Works on Linux, macOS, and Windows.
- **Nix Support**: Includes a `flake.nix` for a reproducible dev environment.

## Prerequisites

- **CMake** (3.25 or newer)
- **C++ Compiler** (GCC 13+, Clang 16+, or MSVC 2022+)
- **Python 3** (Required by GLAD for generating OpenGL headers)
- **System Dependencies** (Linux only):
  - `libx11-dev`, `libxrandr-dev`, `libinerama-dev`, `libxcursor-dev`, `libxi-dev`, `libwayland-dev`, etc.

## How to Use

### 1. Clone the repository
```bash
git clone https://github.com/demm05/CMake-Glfw-OpenGL-Template.git
cd CMake-Glfw-OpenGL-Template
```

### 2. Build the project

#### Using Nix (Linux / macOS)
If you have Nix installed with flakes enabled, you can run the project directly without cloning or manual building:
```bash
nix run github:demm05/CMake-Glfw-OpenGL-Template
```

Or for local development:
```bash
nix run .
```

To enter a development shell:
```bash
nix develop
cmake -B build
cmake --build build
```

#### Linux / macOS (Standard)
```bash
cmake -B build
cmake --build build
```

#### Windows (Run in PowerShell or CMD)
```powershell
cmake -B build
cmake --build build --config Release
```

### 3. Run the application
The executable will be located in `build/bin/`.

```bash
# Linux / macOS
./build/bin/scop

# Windows
.\build\bin\Release\scop.exe
```

## Cross-Platform Support

- **Windows**: Works out of the box with Visual Studio or MinGW. Dependencies are fetched and built automatically.
- **macOS**: Works with Clang/Xcode. Note that macOS supports up to OpenGL 4.1.
- **Linux**: Supports both X11 and Wayland. Ensure you have the necessary development headers installed.

## Project Structure

- `src/`: Source files (`main.cpp`).
- `cmake/`: CMake modules for dependency management.
- `include/`: (Optional) Project-specific headers.

## License
Feel free to use this template for any purpose.
