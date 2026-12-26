--[[ Basic neovim config should only depend on plugins built into vim 
--   And default vim config. Very portable
--]]

--[[
-- SECTION 1: FEATURES
--]]
do
  -- Add filetype plugins
  vim.cmd('filetype indent plugin on')
  vim.cmd('syntax on')
  
  -- Reuse the same window
  vim.opt.hidden = true
  
  -- Make file search recursive
  vim.opt.path:append('**')
  
  -- Better command line completion
  vim.opt.wildmenu = true
  
  -- Show partial commands in the last line of the screen
  vim.opt.showcmd = true
  
  -- Modelines are lines at the top or bottom of a file that configures
  -- how vim is displayed. In practice I'm never going to add something
  -- into the file itself for vim.
  vim.opt.modeline = false
  
  -- Do not follow include directories for complete,
  -- try to use ctags for getting complete for directories outside of current
  -- file
  vim.opt.complete:remove('i')
  
  -- Sync clipboard between OS and Neovim.
  --  Schedule the setting after `UiEnter` because it can increase startup-time.
  --  Remove this option if you want your OS clipboard to remain independent.
  --  See `:help 'clipboard'`
  vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
end

--[[
-- SECTION 2: USABILITY
--]]
do
  -- In several years of using vim I've never had to recover from a swapfile
  -- And have had to do multiple workarounds for having swapfiles
  vim.o.swapfile=false
  -- Set swapfiles to stay alongside files.
  -- Keeping this for reference
  vim.opt.directory='.'
  
  -- Enable undo/redo changes even after closing and reopening a file
  vim.o.undofile = true
  
  -- Search commands
  -- Use case insensitive search, except with capital letters
  vim.o.ignorecase = true
  vim.o.smartcase = true
  
  -- search will jump to matching text
  vim.o.incsearch=true
  
  -- Display the cursor position on the last line of the screen or in the status
  -- line of a window
  vim.o.ruler=true
  
  -- Raise a dialogue asking to save changed files.
  vim.o.confirm=true
  
  -- Use visual bell instead of beeping when doing something wrong
  vim.o.visualbell=true
  
  -- Enable mouse use in all modes
  vim.opt.mouse='a'
  
  -- Set the command window height to 2 lines, to avoid press <Enter> to continue
  vim.opt.cmdheight=2
  
  -- Display line numbers on the left
  vim.o.number=true
  vim.o.relativenumber=true
  
  -- Quickly time out on keycodes, but never time out on mappings  
  vim.o.timeout=false
  vim.o.ttimeout=true
  vim.o.ttimeoutlen=200
end

--[[
-- SECTION 3: INDENTATION and SPELLING
--]]
do
  vim.o.expandtab=true
  vim.o.shiftwidth=4
  vim.o.tabstop=4
  
  vim.o.wrap=false
  vim.o.spell=false
  vim.o.spelllang='en_us'
end

--[[
-- SECTION 4: FILE EXPLORER
--]]
do
  vim.g.netrw_banner = 0
  vim.g.netrw_liststyle = 3
  vim.g.netrw_browse_split = 4
  vim.g.netrw_altv = 1
  vim.g.netrw_winsize = 25
end

--[[
-- SECTION 5: MAPPINGS
--]]
do
  -- Map Y to act like D and C, i.e. to yank until EOL, rather than act like yy
  -- which is the default
  vim.keymap.set('', 'Y', 'y$')
  
  vim.keymap.set('i', 'jk', '<Esc>')
end

--[[
-- SECTION 6: ColourScheme
--]]
do
  -- Other colorschemes I like...
  -- elflord, murphy, ron, pablo, torte,  slate
  vim.cmd.colorscheme 'peachpuff'
end
