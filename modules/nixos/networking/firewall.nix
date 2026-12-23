{ lib, ... }:
{
  config = {
    networking = {
      nftables.enable = true;

      firewall = {
        enable = true;

        allowedTCPPorts = [ ];
        allowedUDPPorts = [ ];

        allowedTCPPortRanges = [ ];
        allowedUDPPortRanges = [ ];

        allowPing = true;

        logReversePathDrops = true;
        logRefusedConnections = false;

        checkReversePath = lib.modules.mkForce false;
      };
    };
  };
}
