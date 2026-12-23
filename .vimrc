"----------------------- PLUGINS --------------------------"

call plug#begin()
Plug 'junegunn/goyo.vim'
call plug#end()


"--------------------- TABS ----------------------------------"

"number of spaces in a TAB
set tabstop=4

"number of spaces a tab counts for when editing. So this value is the number
"of spaces that is inserted when you hit <TAB> and also the number of spaces
"that are removed when you backspace
set softtabstop=4

"<TAB> just becomes a shortcut for "insert four spaces
set expandtab


"--------------------- REMAPPINGS -----------------------"
" Set the leader key to backslash
let mapleader = ";"

" Map `\o` to add a blank line below the current line
nnoremap <leader>o :execute "normal! o"<CR>

" Map \p to add a blank line above the current line
nnoremap <leader>p :put!_<CR>

" Map \0 to add a blank line above and below the current line
nnoremap <leader>0 :execute "normal! O"<CR>j:execute "normal! o"<CR>


"map jk or kj onto <Esc>
"imap kj <Esc>
"imap jk <Esc>
"imap JK <Esc>
"imap KJ <Esc>

" Avoid <C-W> when changing windows, as this closes the
" browser window if you have the wrong window selected.
nnoremap <C-H> <C-W>h
nnoremap <C-J> <C-W>j
nnoremap <C-K> <C-W>k
nnoremap <C-L> <C-W>l

" set 'Y' to yank to end of line, like 'C' & 'D'
map Y y$


"------------------ Behave like IDE ------------------------"

"put blue bar with filename at bottom of screen
set laststatus=2
"put sub-directories on path
set path+=**    
"Offer suggestion for name completion in file search
set wildmenu

"Allow different behaviour for different filetypes
filetype on
filetype indent on
syntax enable
filetype plugin on          " plugins are enabled

" vim-native completion. USE: C-x C-o
set omnifunc=syntaxcomplete#Complete


" Improve display of paired brackets & parentheses
hi MatchParen cterm=bold ctermbg=none ctermfg=magenta

" make cursor 'block' in Normal, and I bar in Insert
let &t_ti.="\<Esc>[1 q"
let &t_SI.="\<Esc>[5 q"
let &t_EI.="\<Esc>[1 q"
let &t_te.="\<Esc>[0 q"

"Fold text so functions are collapsed ('zR' will undo)
set foldmethod=indent
"set foldmethod=manual

" Mark trailing white space with '.' and tabs with a triangle.
set list listchars=tab:▷⋅,trail:⋅,nbsp:⋅


"--------------------- SEARCHING ------------------------"

" highlight searchs - `nohl` to switch off
set hlsearch
" highlight as typing proceeds (before hitting <C-R>
set incsearch

"Remove search highlights on refresh <C-L>
nnoremap <C-L> :nohl<CR><C-L>


"----------- Settings for 'netrw' FIle explorer tree. ------"

" Invoke with Explore or 'Vexplore' 'Vex' 'Sex'
" tree view on file picker.
let g:netrw_liststyle=3 
" Open in right split
let g:netrw_altv=1
" No banner
let g:netrw_banner = 0
" Open in previous window.
let g:netrw_browse_split = 4
" take up 15% of window.
let g:netrw_winsize = 15
"    Other stuff to make projects like NERD-tree; ie.
"    Opening cwd in left pane on starting vim.
"augroup ProjectDrawer
"  autocmd!
"  autocmd VimEnter * :Vexplore
"augroup END


"-------------------- HIGHLIGHTS & COLOURS ------------------"

"highight the cursor line 
set cursorline
"highlight CursorLine ctermbg=grey
highlight CursorLine ctermbg=black
" but don't have the underline
:hi CursorLine cterm=none


" Stop bright highlights of spell check

set spelllang=en_gb

hi clear SpellBad
hi SpellBad cterm=underline ctermfg=brown
hi clear SpellCap "un-capitalised words
hi SpellCap cterm=underline ctermfg=blue

 if &spelllang == 'en_gb'
   hi clear SpellBad
   hi SpellBad cterm=underline ctermfg=brown
   hi clear SpellCap "un-capitalised words
   hi SpellCap cterm=underline ctermfg=blue
 endif

"-------------- RECOGNISE .ms AS GROFF ------------------"

" Even though groff is just ailased to nroff in
" $VIMRUNTIME/syntax/groff.vim
"
augroup groff_filetype
    autocmd!
    autocmd BufNewFile,BufRead *.ms set filetype=groff
augroup END

" Let vim recognies groff files for syntax highlighting
au BufNewFile,BufRead *.groff set filetype=groff
au BufNewFile,BufRead *.mom set filetype=groff
au BufNewFile,BufRead *.ms set filetype=groff

"-------------- RECOGNISE .tex AS LaTeX ------------------"
augroup tex_filetype
    autocmd!
    autocmd BufNewFile,BufRead *.tex set filetype=tex
augroup END

"-------------- RECOGNISE .pro AS text ------------------"
augroup chordpro_files
  autocmd!
  autocmd BufRead,BufNewFile *.pro setlocal filetype=text spell
augroup END


"----------------------- MISC ------------------------------"

"Stop mouseclicks working. This means one can click on a Vim
"window without jumping to the (random) line that was clicked.
"Note: this does not disable other mouse commands.
set ttymouse=

"Stop mouse or touchpad working to avoid acidental touches
set mouse=


" 'compatible' with Vi is not set
set nocp

"Hide all the ~ below text
highlight NonText guifg=bg

" Stop file proliferation
set nobackup
set noswapfile
set nowritebackup
