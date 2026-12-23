{ lib, ... }:
{
  networking = {
    useNetworkd = false;
    interfaces = {
      eth0 = {
        ipv4 = {
          addresses = [
            {
              address = "207.174.104.90";
              prefixLength = 32;
            }
          ];
          routes = [
            {
              address = "0.0.0.0";
              prefixLength = 0;
              via = "207.174.104.65";
              options = {
                onlink = "";
                scope = "global";
              };
            }
          ];
        };
        ipv6 = {
          addresses = [
            {
              address = "2602:fd50:1b0:31:c54e:fece:23b9:a9e7";
              prefixLength = 128;
            }
          ];
          routes = [
            {
              address = "::";
              prefixLength = 0;
              via = "2602:fd50:1b0::1";
              options = {
                onlink = "";
                scope = "global";
              };
            }
          ];
        };
      };
      eth1 = {
        proxyARP = false;
        ipv4.addresses = [
          {
            address = "149.112.50.153";
            prefixLength = 24;
          }
        ];
        ipv6.addresses = [
          {
            address = "2001:504:125:e1::153";
            prefixLength = 64;
          }
        ];
      };
    };

    localCommands = ''
      ip -4 route replace default via 207.174.104.65 dev eth0 onlink
      ip -6 route replace default via 2602:fd50:1b0::1 dev eth0 onlink
    '';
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
    ) (lib.genAttrs [ "eth1" ] (_: null))
  );
}
