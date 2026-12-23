inputs:

let

  inherit (inputs) nixpkgs self;
  inherit (nixpkgs) lib;

  systems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];

  pkgsFor = lib.attrsets.genAttrs systems (
    system:
    import nixpkgs {
      inherit system;
      config = import ./nixpkgs.nix;
      overlays = [ ];
    }
  );

  forAllSystems = fn: lib.attrsets.mapAttrs (_: fn) pkgsFor;

  hosts =
    if builtins.pathExists "${self}/hosts" then
      lib.attrsets.mapAttrs (
        name: _:
        let
          host = import "${self}/hosts/${name}/default.nix";
        in
        if builtins.isFunction host then host { inherit inputs; } else host
      ) (lib.attrsets.filterAttrs (_: type: type == "directory") (builtins.readDir "${self}/hosts"))
    else
      { };

  mkSystem =
    name:
    {
      arch,
      class,
      modules ? [ ],
      imports ? [ ],
      ...
    }@host:
    let
      inherit (inputs) darwin nixpkgs;

      os =
        {
          iso = "linux";
          nixos = "linux";
        }
        .${class} or class;
      system = "${arch}-${os}";

      eval = if class == "darwin" then darwin.lib.darwinSystem else nixpkgs.lib.nixosSystem;

      # everything else in the host file is module config, so hosts can set
      # options like `services` directly without a `modules` wrapper
      hostModule =
        builtins.removeAttrs host [
          "arch"
          "class"
          "imports"
          "modules"
        ]
        // {
          key = "dotfiles#host:${name}";
          _file = "${__curPos.file}";
        };
    in
    eval {
      # `specialArgs` should only be used for arguments that need to be evaluated
      # when resolving module structure (like in imports). for everything else we
      # have `_module.args`
      specialArgs = {
        inherit inputs self;
      };

      modules =
        imports
        ++ modules
        ++ [
          hostModule
        ]
        ++ [
          # import the files required for the class
          "${self}/modules/${class}/default.nix"

          # set the hostname from the host's directory name
          {
            key = "dotfiles#hostname";
            _file = "${__curPos.file}";

            networking.hostName = name;
          }

          # every host takes the nixpkgs the flake already instantiated
          {
            key = "dotfiles#nixpkgs";
            _file = "${__curPos.file}";

            nixpkgs.pkgs = pkgsFor.${system};
          }
        ]
        # nixos needs to be told that nothing else may configure nixpkgs, nix-darwin
        # has no such module and only asserts that `nixpkgs.config` was left alone
        ++ lib.lists.optional (class != "darwin") nixpkgs.nixosModules.readOnlyPkgs
        # without supplying an upstream nixpkgs source, nix-darwin will not be able
        # to build and will complain demanding that you must set this value
        ++ lib.lists.optional (class == "darwin") {
          key = "dotfiles#nixpkgs-darwin";
          _file = "${__curPos.file}";

          nixpkgs.source = nixpkgs;
        };
    };
in

{
  devShells = forAllSystems (pkgs: {
    default = pkgs.callPackage ./programs/shell.nix {
      treefmt-wrapped = self.formatter.${pkgs.stdenv.hostPlatform.system};
    };
  });

  formatter = forAllSystems (pkgs: pkgs.callPackage ./programs/formatter.nix { });

  nixosConfigurations = lib.attrsets.mapAttrs mkSystem (
    lib.attrsets.filterAttrs (_: host: host.class != "darwin") hosts
  );
  darwinConfigurations = lib.attrsets.mapAttrs mkSystem (
    lib.attrsets.filterAttrs (_: host: host.class == "darwin") hosts
  );
}
