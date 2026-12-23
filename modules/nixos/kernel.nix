{ lib, pkgs, ... }:
{
  boot.kernelPackages = lib.modules.mkOverride 500 pkgs.linuxPackages_latest;
}
