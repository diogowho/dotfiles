let
  hashedPassword = "$6$9w5Mx0CsbdVVodsJ$u.ZMdvfDDptG6EyZ.5pMFaXtKBnnGx844y9HQKTULHorOhND0Y7VEr13l.QSfg8RhDc3wSBdmlC7iGSWF4x210";
in
{
  users = {
    mutableUsers = false;
    users = {
      diogo = {
        uid = 1000;
        isNormalUser = true;
        extraGroups = [
          "wheel"
          "networkmanager"
          "nix"
          "network"
          "systemd-journal"
          "power"
        ];
        inherit hashedPassword;
      };
      root = {
        inherit hashedPassword;
      };
    };
  };
}
