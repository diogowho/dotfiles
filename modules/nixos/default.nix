{
  _class = "nixos";

  imports = [
    # keep-sorted start
    ../common
    ./environment
    ./headless.nix
    ./kernel.nix
    ./networking
    ./nix.nix
    ./programs
    ./security
    ./user.nix
    # keep-sorted end
  ];
}
