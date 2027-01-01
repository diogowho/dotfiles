{ lib, config, ... }:
{
  options.services.atlas-probe.enable = lib.mkEnableOption "Enable RIPE Atlas Probe.";
  config = lib.mkIf config.services.atlas-probe.enable {
    virtualisation.oci-containers = {
      backend = "podman";
      containers.ripe-atlas = {
        image = "ghcr.io/jamesits/ripe-atlas:latest";
        pull = "newer";
        volumes = [
          "/etc/ripe-atlas:/etc/ripe-atlas:U"
          "/run/ripe-atlas:/run/ripe-atlas:U"
          "/var/spool/ripe-atlas:/var/spool/ripe-atlas:U"
        ];
        extraOptions = [ "--network=host" ];
        autoStart = true;
        autoRemoveOnStop = false;
        capabilities = {
          ALL = false;
          NET_RAW = true;
          KILL = true;
          SETUID = true;
          SETGID = true;
          CHOWN = true;
          FOWNER = true;
          DAC_OVERRIDE = true;
        };
        environment = {
          RXTXRPT = "yes";
        };
      };
    };

    systemd.tmpfiles.rules = [
      "d /etc/ripe-atlas 0755 101 999 -"
      "d /var/spool/ripe-atlas 2775 101 999 -"
      "d /run/ripe-atlas 0755 102 999 -"
    ];
  };
}
