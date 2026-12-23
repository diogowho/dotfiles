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

    taps = [ ];

    brews = [
      # keep-sorted start
      "cocoapods"
      "container"
      "mole"
      "mtr"
      "node"
      # keep-sorted end
    ];

    casks = [
      # keep-sorted start
      "1password"
      "discord"
      "font-maple-mono"
      "font-sf-mono"
      "font-sf-pro"
      "homebrew-app"
      # "ghostty"
      "music-presence"
      "orbstack"
      "prismlauncher"
      "rex-app"
      "sf-symbols"
      "sketch"
      "steam"
      "unifi-identity-endpoint"
      "utm"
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
  };
}
