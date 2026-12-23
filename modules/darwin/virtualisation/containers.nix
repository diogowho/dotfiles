{ lib, config, ... }:
let
  inherit (lib)
    filterAttrs
    mkIf
    mkOption
    types
    mkEnableOption
    mapAttrs
    concatMapStringsSep
    head
    splitString
    concatStringsSep
    optional
    optionalString
    mapAttrsToList
    ;
  cfg = config.virtualisation.containers;
  enabled = filterAttrs (_: c: c.enable) cfg;
in
{
  options.virtualisation.containers = mkOption {
    type = types.attrsOf (
      types.submodule {
        options = {
          enable = mkEnableOption "Enable this container service.";

          image = mkOption {
            type = types.str;
            description = "Container image to run.";
          };

          pull = mkOption {
            type = types.bool;
            default = false;
            description = "Pull the image before starting the container.";
          };

          envFile = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "Path to an env file passed via --env-file.";
          };

          environment = mkOption {
            type = types.attrsOf types.str;
            default = { };
            description = "Environment variables passed via --env flags.";
          };

          volumes = mkOption {
            type = types.listOf types.str;
            default = [ ];
            description = "List of volume mounts in local:remote format.";
          };

          port = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "Port mapping in local:remote format.";
          };

          cpus = mkOption {
            type = types.int;
            default = 1;
            description = "CPU count allocated to the container.";
          };

          memory = mkOption {
            type = types.str;
            default = "1G";
            description = "Memory limit for the container (e.g. 2G).";
          };

          containerBin = mkOption {
            type = types.str;
            default = "/opt/homebrew/bin/container";
            description = "Path to Apple's container CLI.";
          };
        };
      }
    );
    default = { };
    description = "Services running OCI containers via Apple's container CLI, exposed as launchd user agents.";
  };

  config = mkIf (enabled != { }) {
    launchd.user.agents = mapAttrs (name: c: {
      script = ''
        ${concatMapStringsSep "\n" (v: "mkdir -p ${head (splitString ":" v)}") c.volumes}
        ${optionalString c.pull "${c.containerBin} image pull ${c.image}"}
        ${c.containerBin} rm -f ${name} >/dev/null 2>&1 || true
        exec ${c.containerBin} run --rm --name ${name} \
          ${concatStringsSep " \\\n  " (
            map (v: "--volume ${v}") c.volumes
            ++ optional (c.port != null) "--publish ${c.port}"
            ++ optional (c.envFile != null) "--env-file ${c.envFile}"
            ++ mapAttrsToList (k: v: "--env ${k}=${v}") c.environment
            ++ [
              "--cpus ${toString c.cpus}"
              "--memory ${c.memory}"
              c.image
            ]
          )}
      '';
      serviceConfig = {
        RunAtLoad = true;
        KeepAlive = true;
        StandardOutPath = "/tmp/${name}.out.log";
        StandardErrorPath = "/tmp/${name}.err.log";
      };
    }) enabled;
  };
}
