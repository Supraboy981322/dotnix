{ pkgs, ... }:
{
  environment.systemPackages = [
    ((pkgs.vim-full.override { }).customize {
      name = "vim";
      vimrcConfig = {
        plug.plugins = with pkgs.vimPlugins; [
          ayu-vim
        ];
        customRC = /* vim */ ''
          " buffer search settings
          set smartcase
          set hlsearch
          set ignorecase

          " disable bell sounds
          set noerrorbells
          set novisualbell
          set t_vb=
          set tm=500

          " visual stuff
          set foldcolumn=1
          syntax enable
          set regexpengine=0
          "set background=dark
          "highlight Comment ctermfg=grey guifg=#80a0ff
          "highlight String ctermfg=green guifg=#aaffaa
          "highlight Normal guibg=#000000 ctermfg=white guifg=#ffffff
          set termguicolors
          let ayucolor="dark"
          colorscheme ayu

          " [insert clever category name here]
          set encoding=utf8
          set ffs=unix

          " whitespace and linewrapping
          set expandtab
          set smarttab
          set shiftwidth=3
          set tabstop=3
          set ai "auto indenting
          set si "'smart' indenting
          set wrap

          " statusline (all that's *really* needed)
          set laststatus=2
          set statusline=%f%m%=%y\ %l/%L
          set list
          set listchars=tab:>-,eol:$,trail:~

          "who are you to force style opinions on me?
          let g:zig_recommended_style = 0
          let g:zig_fmt_autosave = 0

          set directory=~/.cache/vim/swap//
          set backupdir=~/.cache/vim/backup//
          set undodir=~/.cache/vim/undo//
        '';
      };
    })
  ];
}
