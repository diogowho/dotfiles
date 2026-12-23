{ pkgs, ... }:
{
  services.dbus.apparmor = "disabled";

  security.apparmor = {
    enable = true;

    enableCache = true;

    killUnconfinedConfinables = true;

    packages = [ pkgs.apparmor-profiles ];
  };
}
