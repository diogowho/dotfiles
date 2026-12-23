{
  environment.variables.BROWSER = "echo";

  systemd = {
    enableEmergencyMode = false;

    settings.Manager = {
      RuntimeWatchdogSec = "20s";
      RebootWatchdogSec = "30s";
    };

    sleep.settings.Sleep = {
      AllowSuspend = false;
      AllowHibernation = false;
    };
  };
}
