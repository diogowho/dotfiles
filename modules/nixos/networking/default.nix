{ lib, config, ... }:
let
  inherit (lib.modules) mkForce mkDefault;
in
{
  imports = [
    # keep-sorted start
    ./bird.nix
    ./fail2ban.nix
    ./firewall.nix
    ./networkmanager.nix
    ./openssh.nix
    ./systemd.nix
    # keep-sorted end
  ];

  networking = {
    hostId = builtins.substring 0 8 (builtins.hashString "md5" config.networking.hostName);

    enableIPv6 = true;

    useDHCP = mkForce false;
    useNetworkd = mkDefault true;

    usePredictableInterfaceNames = mkDefault true;

    nameservers = [
      "1.1.1.2"
      "1.0.0.2"
      "2606:4700:4700::1112"
      "2606:4700:4700::1002"
    ];
  };
}
