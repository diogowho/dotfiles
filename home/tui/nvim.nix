{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    plugins = with pkgs.vimPlugins; [
      # keep-sorted start
      catppuccin-nvim
      cord-nvim
      formatter-nvim
      gitsigns-nvim
      lualine-nvim
      mini-nvim
      neogit
      nvim-lspconfig
      nvim-navic
      plenary-nvim
      telescope-file-browser-nvim
      telescope-fzf-native-nvim
      telescope-nvim
      # keep-sorted end
    ];

    extraPackages = with pkgs; [
      # keep-sorted start
      nil
      nixd
      nixfmt
      yaml-language-server
      yamlfmt
      # keep-sorted end
    ];

    initLua = builtins.readFile ./nvim/init.lua;
  };

  xdg.configFile."nvim/lua".source = ./nvim/lua;
}
