{
  services.resolved = {
    enable = true;

    settings.Resolve.LLMNR = "false";
  };

  systemd = {
    network.wait-online.enable = false;

    services = {
      NetworkManager-wait-online.enable = false;

      systemd-networkd.stopIfChanged = false;
      systemd-resolved.stopIfChanged = false;
    };
  };
}
