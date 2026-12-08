{
  description = "diogo's dotfiles";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nix-darwin = {
      type = "github";
      owner = "nix-darwin";
      repo = "nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      type = "github";
      owner = "nix-community";
      repo = "home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      ...
    }:
    let
      inherit (nixpkgs) lib;

      nixpkgsConfig = {
        allowUnfree = true;
        allowUnfreePredicate = _: true;

        allowBroken = false;
        permittedInsecurePackages = [ ];

        allowUnsupportedSystem = false;

        allowAliases = false;
      };

      forAllSystems =
        f:
        lib.genAttrs
          [
            "aarch64-darwin"
          ]
          (
            system:
            f (
              import nixpkgs {
                inherit system;
                config = nixpkgsConfig;
              }
            )
          );
    in
    {
      devShells = forAllSystems (pkgs: {
        default =
          pkgs.callPackage
            (
              {
                mkShellNoCC,
                just,
                treefmt-wrapped,
              }:
              mkShellNoCC {
                name = "dotfiles";

                packages = [
                  just
                  treefmt-wrapped
                ]
                ++ treefmt-wrapped.runtimeInputs;

                env.DIRENV_LOG_FORMAT = "";
              }
            )
            {
              treefmt-wrapped = self.formatter.${pkgs.stdenv.hostPlatform.system};
            };
      });

      formatter = forAllSystems (
        pkgs:
        pkgs.callPackage (
          {
            treefmt,

            # keep-sorted start
            deadnix,
            keep-sorted,
            nixfmt,
            # keep-sorted end
          }:
          treefmt.withConfig {
            runtimeInputs = [
              # keep-sorted start
              deadnix
              keep-sorted
              nixfmt
              # keep-sorted end
            ];

            settings = {
              on-unmatched = "info";
              tree-root-file = "flake.nix";

              formatter = {
                # keep-sorted start block=yes newline_separated=yes
                deadnix = {
                  command = "deadnix";
                  options = [ "--edit" ];
                  includes = [ "*.nix" ];
                };

                keep-sorted = {
                  command = "keep-sorted";
                  includes = [ "*" ];
                };

                nixfmt = {
                  command = "nixfmt";
                  includes = [ "*.nix" ];
                };
                # keep-sorted end
              };
            };
          }
        ) { }
      );

      darwinConfigurations."mini" = nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = {
          inherit inputs self;
        };
        modules = [
          "${self}/modules/darwin"
          "${self}/home"
          {
            power = {
              restartAfterPowerFailure = true;
              restartAfterFreeze = true;
              sleep = {
                computer = "never";
                display = 10;
              };
            };
            networking = {
              wakeOnLan.enable = true;
              knownNetworkServices = [
                "Ethernet"
                "Thunderbolt Bridge"
                "Wi-Fi"
              ];
            };
          }
        ];
      };
    };
}
