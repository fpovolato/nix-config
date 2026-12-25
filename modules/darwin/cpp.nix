{ ... }:

# C/C++ toolchain on macOS.
# The compiler (Apple Clang), clangd, clang-format and lldb come from the
# Xcode Command Line Tools (`xcode-select --install`); Homebrew adds the build
# systems and analysis tools. Per-project libraries belong in the project's
# own flake (see `nix flake init -t ~/nix-config#cpp`).
{
  homebrew.brews = [
    "cmake"
    "ninja"
    "meson"
    "pkgconf"
    "ccache"
    "cppcheck"
  ];
}
