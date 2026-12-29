-- ===== Enabled features ===== --
vim.o.exrc = true -- Enable loading project-local config
vim.o.mouse = 'a' -- Enable mouse in all modes
vim.o.undofile = true -- Save undo history of each file in vim.o.undodir
vim.o.confirm = true -- if an operation would fail due to unsaved changes in the buffer, raise a dialog asking to confirm instead of failing

-- ===== Appearance ===== --
vim.o.number = true -- Show line numbers
vim.o.relativenumber = true -- Set relative numbered lines
vim.o.termguicolors = true -- Enable 24 bit true colors for tui
vim.o.wrap = false -- Do not wrap long lines
vim.o.cursorline = true -- Highlight the current line
vim.o.cursorlineopt = 'both' -- Highlight the current line and line number
vim.o.showmode = false -- No need to show the current mode at the bottom of the screen: it's already in the statusline
vim.o.pumheight = 10 -- Maximum number of items in pop up menu
vim.o.signcolumn = 'yes' -- Keep signcolumn on by default
vim.o.colorcolumn = '80' -- Show a highlighted column at pos. 80
vim.o.showtabline = 2 -- Always show tabline
vim.o.breakindent = true -- Indent wrapped lines, when vim.o.wrap is on
vim.o.list = true -- Display ghost text for some blank characters
vim.o.listchars = { tab = '» ', trail = '·', nbsp = '␣' } -- Characters to use for ghost text
vim.o.scrolloff = 10 -- Minimal number of screen lines to keep above and below the cursor, except at the beginning and end of a file
vim.o.sidescrolloff = 8 -- Minimal number of screen columns to keep at either side of the cursor if vim.o.wrap is false

-- ===== Behavior ===== --
vim.o.ignorecase = true -- Default to case-insensitive searching
vim.o.smartcase = true -- Restore case-sensitive searching if the search pattern contains capital letters
vim.o.completeopt = { 'menuone', 'noselect' } -- Open the completion menu even when it has only one item and never preselet entries
vim.o.timeoutlen = 400 -- Time to wait (in milliseconds) for a mapped sequence to complete
vim.o.splitbelow = true -- Force all horizontal splits to go below current window
vim.o.splitright = true -- Force all vertical splits to go to the right of current window
vim.o.foldlevelstart = 99 -- Open all folds by default upon opening a file
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end) -- Default to using system clipboard when yanking and pasting
vim.opt.runtimepath:remove '/usr/share/vim/vimfiles' -- Don't load vim plugins
vim.o.whichwrap = 'bs<>[]' -- Which "horizontal" keys are allowed to travel to prev/next line.
-- Normal and visual modes: b (<Backspace>), s (<Space>), < (<Left arrow>) and > (<Right arrow>)
-- Insert and replace modes: [ (<Left arrow>) and ] (<Right arrow>)

-- ===== Indentation ===== --
vim.o.shiftwidth = 4 -- Number of columns that make up one level of indentation. Neovim indents lines by inserting as many literal
-- TAB characters as possible (which have a display width of vim.o.tabstop columns, default 8) followed by the appropriate number of spaces.
vim.o.softtabstop = -1 -- Create "soft" tabstops every vim.o.softtabstop columns (-1 means use the value of vim.o.shiftwidth).
-- When pressing the <Tab> key, neovim will always move the cursor to the next soft tabstop instead of inserting a literal TAB character.
-- By default, this would only happen when the cursor is placed in leading whitespace
vim.o.smartindent = true -- Smart autoindent when starting a new line

