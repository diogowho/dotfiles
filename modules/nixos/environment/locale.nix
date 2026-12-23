{ lib, ... }:
{
  time = {
    timeZone = lib.modules.mkDefault "Europe/Lisbon";
    hardwareClockInLocalTime = true;
  };

  i18n = {
    defaultLocale = lib.modules.mkDefault "en_GB.UTF-8";

    extraLocales = lib.modules.mkDefault [
      "en_US.UTF-8/UTF-8"
      "en_GB.UTF-8/UTF-8"
    ];
  };
}
