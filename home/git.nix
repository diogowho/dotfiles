{
  lib,
  pkgs,
  config,
  ...
}:
{
  programs.git = {
    enable = true;
    package = pkgs.gitMinimal;

    lfs = {
      enable = false;
      skipSmudge = true;
    };

    signing = {
      format = "ssh";
      key = "${config.home.homeDirectory}/.ssh/id_mldsa44_ed25519.pub";
      signByDefault = true;
    };

    settings = {
      user = {
        name = "Diogo Castro";
        email = "hello" + "@" + "diogocastro" + "." + "net";
      };

      alias = {
        s = "status -s";
        wopsy = "commit --ammend -m";
      };

      init.defaultBranch = "main";
      color.ui = "auto";
      help.autocorrect = 10;

      diff = {
        algorithm = "histogram";
        colorMoved = "plain";
        mnemonicprefix = true;
      };

      core.whitespace = "fix,-indent-with-non-tab,trailing-space,cr-at-eol";

      branch = {
        autosetupmerge = "true";

        sort = "committerdate";
      };

      commit.verbose = true;

      fetch.prune = true;

      pull = {
        default = "current";
        ff = "only";
      };

      push.autoSetupRemote = true;

      rebase = {
        updateRefs = true;
        autoSquash = true;
        autoStash = true;
      };

      transfer.fsckObjects = true;
      fetch.fsckObjects = true;
      receive.fsckObjects = true;
    };

    ignores = [
      ".cache/"
      ".DS_Store"
      ".Trashes"
      ".Trash-*"
      "*.bak"
      "*.swp"
      "tmp/"
      "target/"
      ".direnv/"
      "node_modules"
    ];
  };

  home.activation = lib.mkIf (pkgs.stdenv.hostPlatform.isDarwin && config.programs.git.enable) {
    removeExistingGitconfig = lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
      rm -f ~/.gitconfig
    '';
  };
}
