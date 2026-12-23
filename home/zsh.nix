{ lib, ... }:
let
  inherit (lib) mkOrder;
in
{
  programs.zsh = {
    enable = true;
    package = null;

    autosuggestion.enable = true;
    fastSyntaxHighlighting.enable = true;

    shellAliases = {
      # keep-sorted start
      bundles = "osascript -e 'tell application \"System Events\" to get bundle identifier of every process whose background only is false'";
      cat = "bat";
      cd = "z";
      cp = "cp -iv";
      df = "df -h";
      f = "open -a Finder";
      g = "git";
      k = "kubectl";
      la = "ls -la";
      lg = "lazygit";
      ll = "ls -l";
      ls = "eza";
      lt = "ls --tree";
      mkdir = "mkdir -pv";
      mtr = "sudo mtr";
      mv = "mv -iv";
      rm = "rm -v";
      tcpdump = "sudo tcpdump";
      v = "eval $EDITOR";
      # keep-sorted end
    };

    initContent = mkOrder 500 "PROMPT='%F{blue}%~ %f%(?.%F{magenta}.%F{red})~> %f'";

    history = {
      ignoreDups = true;
      ignoreSpace = true;
      extended = true;
      share = true;
      size = 1000000000;
    };
  };
}
