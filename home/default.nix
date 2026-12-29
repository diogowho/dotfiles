{ inputs, self, ... }:
{
  home-manager = {
    extraSpecialArgs = {
      inherit inputs self;
    };

    backupFileExtension = "bak";
    useGlobalPkgs = true;
    useUserPackages = true;

    users.diogo.imports = [
      # keep-sorted start
      ./cli
      ./git.nix
      ./gui
      ./nix-your-shell.nix
      ./packages.nix
      ./secrets.nix
      ./ssh.nix
      ./tui
      ./zsh.nix
      # keep-sorted end
    ];

    verbose = true;

    sharedModules = [ (self + /modules/home/default.nix) ];
  };
}
