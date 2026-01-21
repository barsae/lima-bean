source $VIMRUNTIME/defaults.vim

nnoremap H ^
nnoremap L $
vnoremap H ^
vnoremap L $
inoremap jk <ESC>
vnoremap jk <ESC>
set tabstop=2 softtabstop=0 expandtab shiftwidth=2 smarttab
set timeoutlen=125

nnoremap <Space> @q
vnoremap <Space> :'<,'>normal @q<Enter>

set nowrap

nnoremap <leader>w :%s/\s\+$//g<Return>

nnoremap <Leader>2 :set tabstop=2 softtabstop=0 expandtab shiftwidth=2 smarttab<Return>
nnoremap <Leader>4 :set tabstop=4 softtabstop=0 expandtab shiftwidth=4 smarttab<Return>

nnoremap j gj
nnoremap k gk
nnoremap <C-t> :tabnew<Return>
