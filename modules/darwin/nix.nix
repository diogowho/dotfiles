{ pkgs, ... }:
let
  sudoers = "@admin";
in
{
  nix = {
    gc = {
      automatic = true;
      options = "--delete-older-than 3d";

      interval = {
        Hour = 3;
        Minute = 15;
      };
    };

    channel.enable = false;

    settings = {
      min-free = 5 * 1024 * 1024 * 1024;
      max-free = 20 * 1024 * 1024 * 1024;

      auto-optimise-store = true;

      allowed-users = [ sudoers ];
      trusted-users = [ sudoers ];

      use-registries = true;
      flake-registry = "";

      max-jobs = "auto";

      sandbox = pkgs.stdenv.hostPlatform.isLinux;

      http3 = true;

      keep-going = true;

      log-lines = 30;

      experimental-features = [
        "flakes"
        "nix-command"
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
