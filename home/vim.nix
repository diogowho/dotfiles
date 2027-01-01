{
  programs.vim = {
    enable = true;

    settings = {
      expandtab = true;
      hidden = true;
      history = 1000;
      ignorecase = true;
      mouse = "a";
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      smartcase = true;
      tabstop = 2;
      undodir = [ "~/.vim/undodir" ];
      undofile = true;
    };

    extraConfig = ''
      let mapleader = " "
      set softtabstop=2
      set linebreak
      set noswapfile
      set nobackup
      set noerrorbells
      set so=4
      set updatetime=500
      set spell spelllang=en_gb
      set hlsearch
      set incsearch

      syntax on
      filetype plugin indent on
    '';
  };
}
