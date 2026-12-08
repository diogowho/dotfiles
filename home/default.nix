{ self, ... }:
{
  home-manager = {
    backupFileExtension = "bak";
    useGlobalPkgs = true;
    useUserPackages = true;

    users.diogo.imports = [
      # keep-sorted start
      ./cli
      ./git.nix
      ./ssh.nix
      ./tui
      ./zsh.nix
      # keep-sorted end
    ];

    verbose = true;

    sharedModules = [ (self + /modules/home/default.nix) ];
  };
}
