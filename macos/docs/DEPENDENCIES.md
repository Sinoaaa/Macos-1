# Host dependencies

## Baseline

- Apple Silicon Mac
- macOS 14 Sonoma or newer
- Xcode 16 or newer, including command-line tools and the Metal toolchain
- Rosetta 2
- Git
- GNU Make
- CMake 3.27 or newer
- Ninja
- Meson 1.3 or newer
- Python 3
- pkg-config
- Bison and Flex

## DXMT cross build

DXMT currently documents these important requirements:

- LLVM 15 exactly, including headers and static libraries;
- a Wine 8+ build directory containing headers and tools;
- a Windows cross-compiler such as mingw-w64 or llvm-mingw;
- x86_64 output for the current Wine cross-build path.

The `make llvm` target builds a project-local LLVM 15.0.7 and does not install it globally.

## Wine build

The experimental Wine source target expects x86_64 dependency libraries that can be loaded by an x86_64 process under Rosetta. `MAC_DEPS_PREFIX` can point to a package-manager prefix containing those libraries. The build intentionally starts with a small option set and lets Wine's `configure` report missing optional components.

## Not automatically installed

No script installs Xcode, Rosetta 2, Homebrew/MacPorts, SDKs, or system packages. This is deliberate: system changes require explicit review.
