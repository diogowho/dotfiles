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
}
