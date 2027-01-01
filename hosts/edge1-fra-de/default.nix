{ inputs, ... }:
{
  arch = "x86_64";
  class = "nixos";

  imports = [
    inputs.disko.nixosModules.disko
    ./hardware.nix
    ./networking.nix
  ];

  services = {
    bird.enable = true;
    atlas-probe.enable = true;
  };
}
