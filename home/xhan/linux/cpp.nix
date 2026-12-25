{ pkgs, ... }:

# C/C++ toolchain on NixOS: GCC as the default compiler, the LLVM tools
# (clangd, clang-tidy, clang-format) for editors, debuggers and build systems.
# Per-project libraries belong in the project's own flake
# (see `nix flake init -t ~/nix-config#cpp`).
{
  home.packages = with pkgs; [
    gcc
    gnumake
    cmake
    ninja
    meson
    pkg-config
    ccache

    clang-tools
    cppcheck

    gdb
    lldb
    valgrind
  ];
}
