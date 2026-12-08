{ inputs, self, ... }:
{
  _class = "darwin";

  imports = [
    inputs.home-manager.darwinModules.home-manager
    # keep-sorted start
    ./brew.nix
    ./hardware
    ./mas.nix
    ./network
    ./nix.nix
    ./preferences
    ./security
    # keep-sorted end
  ];

  system = {
    primaryUser = "diogo";
    stateVersion = 6;
    configurationRevision = self.shortRev or self.dirtyShortRev or "dirty";
  };

  users.users.diogo = {
    home = "/Users/diogo";
    shell = "/bin/zsh";
    openssh.authorizedKeys.keys = [
      "ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBIoLBrvD9tOVoEZJipMfREn6T256wlGA5byShQCC+rFIX142g+AL82suRglRksPLO+0sgJiaX5VDIcNMFQdMYYc= rex@iPhone"
    ];
  };
}
