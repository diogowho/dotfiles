{ lib, ... }:
{
  programs.lazygit = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      update.method = "never";

      gui.separateStagedAndUnstagedFiles = false;

      git = {
        diffRenderers = lib.lists.singleton {
          command = lib.strings.escapeShellArgs [
            "delta"
            "--paging=never"
            "--line-numbers"
            "--hyperlinks"
            "--hyperlinks-file-link-format=lazygit-edit://{path}:{line}"
          ];
        };
      };
    };
  };
}
