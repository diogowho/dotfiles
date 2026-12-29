{ inputs, ... }:
{
  _class = "darwin";

  imports = [
    inputs.home-manager.darwinModules.home-manager
    # keep-sorted start
    ../../home
    ../common
    ./hardware
    ./networking
    ./nix.nix
    ./preferences
    ./programs
    ./secrets.nix
    ./security
    ./startup.nix
    ./user.nix
    ./virtualisation
    # keep-sorted end
  ];

  system.primaryUser = "diogo";
}
