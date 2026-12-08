{ ... }:

{
  nix-homebrew = {
    enable = true;
    user = "xhan";
  };

  homebrew = {
    enable = true;

    enableZshIntegration = true;
    enableFishIntegration = true;

    brews = [
      "git"
      "gitleaks"
      "gh"
      "fish"
      "starship"
      "eza"
      "bat"
      "ripgrep"
      "fd"
      "jq"
      "fzf"
      "neovim"
      "tmux"
      "tuios"
      "fastfetch"
      "mkcert"
      "rustup"
      "opencode"
      "herdr"
      "ffmpeg"
    ];

    # ZenNotes is not in homebrew/cask; its official tap provides it.
    taps = [ "zennotes/tap" ];

    casks = [
      # Normie Apps
      "discord"
      "spotify"
      "obsidian"
      "zennotes/tap/zennotes"
      # Launcher replacing Spotlight (see home/xhan/darwin/raycast.nix).
      "raycast"
      # Menu bar toolkit: keep-awake, system monitor and volume mixer.
      "vorssaint"

      # Content Creation
      "artcraft-launcher"

      # Terminal Stuff
      "ghostty"
      "font-jetbrains-mono-nerd-font"

      # Coding
      "chatgpt"
      "claude"
      "claude-code"
      "codex"
      "zed"

      # Browsers
      "zen"
      "brave-browser"
      "firefox"
      "librewolf"
      "helium-browser"
      # The "chromium" cask is disabled (fails the Gatekeeper check).
      "ungoogled-chromium"
    ];

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      # Uninstall formulae and casks missing from this file, after installing
      # the listed ones. "zap" is avoided: it would also trash the removed
      # apps' data.
      cleanup = "uninstall";
    };
  };
}
