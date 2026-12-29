{ lib, ... }:
{
  networking = {
    useNetworkd = false;
    interfaces = {
      eth0 = {
        ipv4.addresses = [
          {
            address = "199.16.241.1";
            prefixLength = 24;
          }
          {
            address = "193.148.249.238";
            prefixLength = 24;
          }
        ];
        ipv6.addresses = [
          {
            address = "2a14:6f44:12::";
            prefixLength = 48;
          }
          {
            address = "2a14:6f44:1e::";
            prefixLength = 48;
          }
          {
            address = "2a0c:9a40:1030::1255";
            prefixLength = 64;
          }
        ];
      };
      eth1 = {
        proxyARP = false;
        ipv6.addresses = [
          {
            address = "2001:7f8:ca:1:0:20:7118:1";
            prefixLength = 64;
          }
        ];
      };
      eth2 = {
        proxyARP = false;
        ipv4.addresses = [
          {
            address = "185.0.30.83";
            prefixLength = 24;
          }
        ];
        ipv6.addresses = [
          {
            address = "2001:7f8:11c:1:0:20:7118:1";
            prefixLength = 64;
          }
        ];
      };
    };

    defaultGateway = {
      address = "193.148.249.1";
      source = "199.16.241.1";
      interface = "eth0";
    };
    defaultGateway6 = {
      address = "2a0c:9a40:1030::1";
      source = "2a14:6f44:12::";
      interface = "eth0";
    };
  };

  boot.kernel.sysctl = lib.mapAttrs (_: lib.mkForce) (
    lib.concatMapAttrs (
      i: _:
      let
        v = false;
      in
      {
        "net.ipv4.conf.${i}.proxy_arp" = v;
        "net.ipv4.conf.${i}.proxy_arp_pvlan" = v;
        "net.ipv4.conf.${i}.send_redirects" = v;
        "net.ipv4.conf.${i}.accept_redirects" = v;
        "net.ipv6.conf.${i}.proxy_ndp" = v;
        "net.ipv6.conf.${i}.accept_ra" = v;
        "net.ipv6.conf.${i}.autoconf" = v;
        "net.ipv6.conf.${i}.accept_redirects" = v;
        "net.ipv6.conf.${i}.router_solicitations" = v;
      }
    ) (lib.genAttrs [ "eth1" "eth2" ] (_: null))
  );
}
