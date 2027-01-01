{
  _class,
  ...
}:
let

  sudoers = if (_class == "nixos") then "@wheel" else "@admin";
in
{
  nix = {
    gc = {
      automatic = true;
      options = "--delete-older-than 3d";
    };

    channel.enable = false;

    settings = {
      min-free = 5 * 1024 * 1024 * 1024;
      max-free = 20 * 1024 * 1024 * 1024;

      auto-optimise-store = false;

      allowed-users = [ sudoers ];
      trusted-users = [ sudoers ];

      use-registries = true;
      flake-registry = "";

      max-jobs = "auto";

      http3 = true;

      keep-going = true;

      log-lines = 30;

      experimental-features = [
        "flakes"
        "nix-command"
        "auto-allocate-uids"
        "cgroups"
      ];

      warn-dirty = false;

      http-connections = 50;

      accept-flake-config = false;

      keep-derivations = true;
      keep-outputs = true;

      use-xdg-base-directories = true;
    };
  };
}
