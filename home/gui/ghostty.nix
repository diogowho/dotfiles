{
  programs.ghostty = {
    enable = true;
    package = null;

    enableZshIntegration = true;

    settings = {
      # keep-sorted start
      app-notifications = "no-clipboard-copy,config-reload";
      background-opacity = 0.95;
      cursor-style = "bar";
      font-family = "Maple Mono";
      font-size = 18;
      macos-option-as-alt = "left";
      macos-titlebar-style = "tabs";
      notify-on-command-finish = "unfocused";
      notify-on-command-finish-action = "bell,notify";
      theme = "light:Catppuccin Latte,dark:Catppuccin Mocha";
      window-padding-balance = true;
      window-save-state = "always";
      # keep-sorted end
    };
  };
}
