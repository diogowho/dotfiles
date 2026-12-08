{ config, ... }:
{
  homebrew = {
    enable = true;
    enableZshIntegration = true;

    caskArgs.require_sha = true;
    global.autoUpdate = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
      extraFlags = [ "--force-cleanup" ];
    };

    taps = [ "nikitabobko/tap" ];

    brews = [
      # keep-sorted start
      "chezmoi"
      "cocoapods"
      # "go"
      # "helm"
      # "helmfile"
      "just"
      # "kubernetes-cli"
      "mistral-vibe"
      "mole"
      "mtr"
      "neovim"
      "node"
      "opentofu"
      "swiftformat"
      # keep-sorted end
    ];

    casks = [
      # keep-sorted start
      "cryptomator"
      "font-maple-mono"
      "font-sf-mono"
      "font-sf-pro"
      "ghostty"
      "homebrew-app"
      "mistral-vibe-app"
      "nikitabobko/tap/aerospace"
      "orbstack"
      "rex-app"
      "sf-symbols"
      "sketch"
      "xcodes-app"
      "zed"
      # keep-sorted end
    ];
  };

  environment = {
    variables = {
      HOMEBREW_NO_ANALYTICS = "1";
      HOMEBREW_NO_INSECURE_REDIRECT = "1";
      HOMEBREW_NO_EMOJI = "1";
      HOMEBREW_NO_ENV_HINTS = "1";
    };

    systemPath = [ config.homebrew.prefix ];
  };
}
