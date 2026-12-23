{
  lib,
  config,
  pkgs,
  ...
}:
{
  config = lib.mkIf config.services.bird.enable {
    networking.firewall.allowedTCPPorts = [ 179 ];

    services.bird = {
      package = pkgs.bird3;
      config = ''
        define ASN_SELF = 207118;

        include "tables.conf";
        include "pref.conf";
        include "communities.conf";
        include "attributes.conf";
        include "constants.conf";

        include "functions/*.conf";
        include "filters/*.conf";
        include "protocols/*.conf";
        include "templates/*.conf";

        router id IP4_HOST;
        log syslog all;

        include "routes.conf";
        include "peers/*.conf";
      '';
      checkConfig = false;
    };
  };
}
