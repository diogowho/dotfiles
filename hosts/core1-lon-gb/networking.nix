{
  networking = {
    useNetworkd = false;
    interfaces.eth0 = {
      ipv4.addresses = [
        {
          address = "45.15.106.12";
          prefixLength = 24;
        }
      ];
      ipv6.addresses = [
        {
          address = "2a14:6f44:13::";
          prefixLength = 48;
        }
        {
          address = "2a14:6f44:1e::";
          prefixLength = 48;
        }
        {
          address = "2602:fa7e:11::38";
          prefixLength = 48;
        }
      ];
    };

    defaultGateway = {
      address = "45.15.106.1";
      interface = "eth0";
    };
    defaultGateway6 = {
      address = "2602:fa7e:11::1";
      source = "2a14:6f44:13::";
      interface = "eth0";
    };
  };
}
