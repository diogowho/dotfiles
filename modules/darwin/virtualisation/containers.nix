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
          enable = mkEnableOption "Enable this container.";

          image = mkOption {
            type = types.str;
            description = "Container image to run.";
          };

          pull = mkOption {
            type = types.enum [
              "always"
              "never"
            ];
            default = "never";
            description = "Image pull policy for the container.";
          };

          envFile = mkOption {
            type = types.nullOr types.str;
            default = null;
            description = "Path to an env file.";
          };

          environment = mkOption {
            type = types.attrsOf types.str;
            default = { };
            description = "Environment variables to set for this container.";
          };

          volumes = mkOption {
            type = types.listOf types.str;
            default = [ ];
            description = "List of volumes to attach to this container.";
          };

          ports = mkOption {
            type = types.listOf types.str;
            default = [ ];
            description = "Network ports to publish from the container to the outer host.";
          };

          cpus = mkOption {
            type = types.int;
            default = 1;
            description = "Number of CPUs to allocate to this container.";
          };

          memory = mkOption {
            type = types.str;
            default = "1G";
            description = "Amount of memory to allocate to this container.";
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
    description = "OCI containers running via Apple's container CLI, exposed as launchd user agents.";
  };

  config = mkIf (enabled != { }) {
    launchd.user.agents = mapAttrs (name: c: {
      script = ''
        ${concatMapStringsSep "\n" (v: "mkdir -p ${head (splitString ":" v)}") c.volumes}
        ${optionalString (c.pull == "always") "${c.containerBin} image pull ${c.image}"}
        ${c.containerBin} rm -f ${name} >/dev/null 2>&1 || true
        exec ${c.containerBin} run --rm --name ${name} \
          ${concatStringsSep " \\\n  " (
            map (v: "--volume ${v}") c.volumes
            ++ map (p: "--publish ${p}") c.ports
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
