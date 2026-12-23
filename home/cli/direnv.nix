{ pkgs, config, ... }:
{
  programs.direnv = {
    enable = true;
    silent = true;

    nix-direnv = {
      enable = true;
      package = pkgs.nix-direnv.override { nix = config.nix.package; };
    };

    config = {
      whitelist = {
        prefix = [ "~/Developer" ];
      };
    };
  };
}
