{ lib, nixpkgs-unstable, ... }:

{
  # Unfree packages are allowed one by one. Home Manager shares this
  # configuration through home-manager.useGlobalPkgs.
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "brave"
      "claude-code"
      "discord"
      "obsidian"
      "spotify"
    ];

  # Coding agents release often, so they come from nixos-unstable while the
  # rest of the system stays on the stable release. The unstable package set
  # reuses this configuration, including the unfree list above.
  nixpkgs.overlays = [
    (final: prev:
      let
        unstable = import nixpkgs-unstable {
          inherit (final.stdenv.hostPlatform) system;
          inherit (final) config;
        };
      in {
        inherit (unstable) claude-code codex herdr opencode;
      })
  ];
}
