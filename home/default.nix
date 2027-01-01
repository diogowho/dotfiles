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
      {
        xdg.enable = true;
      }
      # keep-sorted start
      ./bat.nix
      ./btop.nix
      ./delta.nix
      ./direnv.nix
      ./eza.nix
      ./fastfetch.nix
      ./fd.nix
      ./gh.nix
      ./ghostty.nix
      ./git.nix
      ./lazygit.nix
      ./nix-your-shell.nix
      ./nvim.nix
      ./packages.nix
      ./ripgrep.nix
      ./secrets.nix
      ./ssh.nix
      ./vim.nix
      ./zed.nix
      ./zoxide.nix
      ./zsh.nix
      # keep-sorted end
    ];

    verbose = true;

    sharedModules = [ (self + /modules/home/default.nix) ];
  };
}
