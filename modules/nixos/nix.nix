{
  nix = {
    gc.dates = "Mon *-*-* 03:00";

    optimise = {
      automatic = true;
      dates = [ "04:00" ];
    };

    settings = {
      use-cgroups = true;
      auto-allocate-uids = true;
    };
  };
}
