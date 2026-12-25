"------------------------------------------------------------
" Features 
"
" Set 'nocompatible' to ward off unexpected things that your distro might
" have made, as well as sanely reset options when re-sourcing .vimrc
set nocompatible
 
" Attempt to determine the type of a file based on its name and possibly its
" contents. Use this to allow intelligent auto-indenting for each filetype,
" and for plugins that are filetype specific.
filetype indent plugin on
 
" Enable syntax highlighting
syntax on

" Re-use the same window and switch from an unsaved buffer without saving it 
" first. Also allows you to keep an undo history for multiple files when 
" re-using the same window in this way. Note that using persistent undo also lets 
" you undo in multiple files even in the same window, but is less efficient and 
" is actually designed for keeping undo history after closing Vim entirely. 
" Vim will complain if you try to quit without saving, and swap files will 
" keep you safe if your computer crashes.
set hidden
 
" make find search recursive
set path+=**

" Better command-line completion
set wildmenu
 
" Show partial commands in the last line of the screen
set showcmd
 
" Modelines are where a line at the top or bottom of the existing file
" configures how vim is displayed 
set nomodeline

" Do not follow include directories for complete, 
" try to use ctags for getting complete for directories outside of current
" file
set complete-=i

"------------------------------------------------------------
" Usability options 
"
"set command to use exuberant ctags to create tags for vim to use
"command! MakeTags !ctags -R . 

" Set swapfiles to stay alonside files
set directory=.

"" Search commands
" Use case insensitive search, except when using capital letters
set ignorecase
set smartcase
" Highlight searches (use <C-L> to temporarily turn off highlighting; see the
" mapping of <C-L> below)
set hlsearch
"set incsearch "search will display matching text

set magic "use regex - should be default
 
" Allow backspacing over autoindent, line breaks and start of insert action
set backspace=indent,eol,start
 
" When opening a new line and no filetype-specific indenting is enabled, keep
" the same indent as the line you're currently on. Useful for READMEs, etc.
set autoindent
 
" Stop certain movements from always going to the first character of a line.
set nostartofline
 
" Display the cursor position on the last line of the screen or in the status
" line of a window
set ruler
 
" Always display the status line, even if only one window is displayed
set laststatus=2
 
" Instead of failing a command because of unsaved changes, instead raise a
" dialogue asking if you wish to save changed files.
set confirm
 
" Use visual bell instead of beeping when doing something wrong
set visualbell
set t_vb=
 
" Enable use of the mouse for all modes
set mouse=a
 
" Set the command window height to 2 lines, to avoid many cases of having to
" "press <Enter> to continue"
set cmdheight=2
 
" Display line numbers on the left
set number
 
" Quickly time out on keycodes, but never time out on mappings
set notimeout ttimeout ttimeoutlen=200

"Add spell check in vim
set spell spelllang=en_us

"Set font size to be bigger
set guifont=Monospace
"------------------------------------------------------------
" Indentation options {{{1
"
" Indentation settings according to personal preference.
 
" Indentation settings for using 4 spaces instead of tabs.
" Do not change 'tabstop' from its default value of 8 with this setup.
"set shiftwidth=4
"set softtabstop=4
set expandtab
 
" Indentation settings for using hard tabs for indent. Display tabs as
" four characters wide.
set shiftwidth=4
set tabstop=4

set wrap!
set spell!
 
"------------------------------------------------------------
"netrw
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 4
let g:netrw_altv = 1
let g:netrw_winsize = 25
"open netrw window with vim
"augroup ProjectDrawer
"  autocmd!
"  autocmd VimEnter * :Vexplore
"augroup END

"------------------------------------------------------------
" Mappings {{{1
"
" Useful mappings
 
" Map Y to act like D and C, i.e. to yank until EOL, rather than act as yy,
" which is the default
map Y y$

" Map <C-L> (redraw screen) to also turn off search highlighting until the
" next search
nnoremap <C-L> :nohl<CR><C-L>

" Map jk to move back to normal mode
inoremap jk <esc>

vnoremap <silent> * :<C-u>call VisualSelection('', '')<CR>/<C-R>=@/<CR><CR>

"------------------------------------------------------------
"Set colorscheme
"
colo slate

"Other colorschemes I like...
"elflord, murphy, ron, pablo, torte,  slate

"------------------------------------------------------------
"Functions

function! VisualSelection(direction, extra_filter) range
    let l:saved_reg = @"
    execute "normal! vgvy"

    let l:pattern = escape(@", "\\/.*'$^~[]")
    let l:pattern = substitute(l:pattern, "\n$", "", "")

    if a:direction == 'gv'
        call CmdLine("Ack '" . l:pattern . "' " )
    elseif a:direction == 'replace'
        call CmdLine("%s" . '/'. l:pattern . '/')
    endif

    let @/ = l:pattern
    let @" = l:saved_reg
endfunction
