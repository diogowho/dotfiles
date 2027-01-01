{
  _class = "nixos";

  imports = [
    # keep-sorted start
    ../common
    ./documentation.nix
    ./environment
    ./headless.nix
    ./kernel.nix
    ./networking
    ./nix.nix
    ./packages.nix
    ./programs
    ./security
    ./services
    ./user.nix
    # keep-sorted end
  ];
}
