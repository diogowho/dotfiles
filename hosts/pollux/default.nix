{
  arch = "aarch64";
  class = "darwin";

  power = {
    restartAfterPowerFailure = true;
    restartAfterFreeze = true;
    sleep = {
      computer = "never";
      display = 10;
    };
  };

  networking = {
    wakeOnLan.enable = true;
    knownNetworkServices = [
      "Ethernet"
      "Thunderbolt Bridge"
      "Wi-Fi"
    ];
  };

  homebrew = {
    casks = [
      # keep-sorted start
      "lulu"
      "prismlauncher"
      "rex-app"
      "steam"
      "unifi-identity-endpoint"
      # "utm"
      # keep-sorted end
    ];
  };
}
