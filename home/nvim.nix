{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    initLua = builtins.readFile ./nvim/init.lua;

    plugins = with pkgs.vimPlugins; [
      # keep-sorted start block=yes
      SchemaStore-nvim
      blink-cmp
      catppuccin-nvim
      cloak-nvim
      conform-nvim
      gitsigns-nvim
      lualine-nvim
      lz-n
      mini-nvim
      nvim-lspconfig
      snacks-nvim
      telescope-file-browser-nvim
      telescope-fzf-native-nvim
      telescope-nvim
      # keep-sorted end
    ];

    extraPackages = with pkgs; [
      # keep-sorted start
      nil
      nixd
      # keep-sorted end
    ];
  };

  xdg.configFile."nvim/lua".source = ./nvim/lua;
}
