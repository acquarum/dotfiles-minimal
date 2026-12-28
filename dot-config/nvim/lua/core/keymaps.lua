-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = require('core.helpers').map

-- Disable the spacebar key's default behavior in Normal and Visual modes
map('<Space>', '<Nop>', { mode = { 'n', 'v' } })

-- Visual
map('<Esc>', '<cmd>nohlsearch<CR>', 'Clear search highlights')
map('<leader>lw', '<cmd>set wrap!<CR>', 'Toggle [l]ine [w]rapping')
map('<C-d>', '<C-d>zz', 'Scroll downwards by half a screen')
map('<C-u>', '<C-u>zz', 'Scroll upwards by half a screen')
map('n', 'nzzzv', 'Go to next search match')
map('N', 'Nzzzv', 'Go to previous search match')
map('gb', '<C-t>', 'Go back to previous location after jump')

-- Text editing
map('J', 'mzJ`z', 'Join lines without moving cursor')
map('U', '<C-r>', 'Redo (undo undo)')
map(
  '>',
  '>gv',
  { desc = 'Increase indentation of selected text without leaving visual mode', mode = 'v' }
)
map(
  '<',
  '<gv',
  { desc = 'Decrease indentation of selected text without leaving visual mode', mode = 'v' }
)
map('<A-J>', '<cmd>m+<CR>==', 'Move line down')
map('<A-K>', '<cmd>m-2<CR>==', 'Move line up')
map('<A-J>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down', mode = 'v' })
map('<A-K>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up', mode = 'v' })
map('x', '"_x', 'Delete single character without copying into register')
map('p', '"_dP', { desc = 'Paste without replacing yanked text', mode = 'v' })
map('<leader>p', 'p', { desc = 'Paste and repace yanked text', mode = 'v' })

-- Buffers
map('<Tab>', '<cmd>bn<CR>', 'Swich to next open buffer')
map('<S-Tab>', '<cmd>bp<CR>', 'Swich to previous open buffer')
map('<leader>bd', '<cmd>bd<CR>', 'Delete current buffer and close window')
map('<leader>nb', '<cmd>enew<CR>', 'Create new buffer')

-- Window management and navigation
map('<leader>\\', '<C-w>v', 'Split window vertically')
map('<leader>-', '<C-w>s', 'Split window horizontally')
map('<leader>=', '<C-w>=', 'Resize split windows to be of equal width and height')
map('<leader>wq', '<cmd>close<CR>', 'Close the current window')
map('<leader>to', '<cmd>tab split<CR>', 'Open new tabpage on current buffer')
map('<leader>tq', '<cmd>tabc<CR>', 'Close current tabpage')
map('<leader>tn', '<cmd>tabn<CR>', 'Go to next tabpage')
map('<leader>tp', '<cmd>tabp<CR>', 'Go to previous tabpage')
map('<C-A-k>', '<cmd>resize -2<CR>')
map('<C-A-j>', '<cmd>resize +2<CR>')
map('<C-A-h>', '<cmd>vertical resize -2<CR>')
map('<C-A-l>', '<cmd>vertical resize +2<CR>')
map('<ESC>', [[<C-\><C-n>]], { desc = 'Terminal mode: return to normal mode', mode = 't' })
map('<leader>ts', '<cmd>wincmd s | terminal<CR>', 'Open terminal in split window')
map('<leader>tw', '<cmd>terminal<CR>', 'Open terminal in current window')

-- Diagnostic keymaps
map('<leader>d', vim.diagnostic.open_float, 'Open floating [D]iagnostics')
map('<leader>q', vim.diagnostic.setloclist, 'Diagnostic [Q]uickfix list')

-- Undotree
map('<leader>u', '<cmd>Undotree<CR>', 'Open or close Undotree')

-- External plugins

map(
  '<leader>vps',
  function() vim.pack.update(nil, { offline = true }) end,
  'Inspect installed packages and pending updates'
)
map('<leader>vpu', vim.pack.update, 'Update all packages')

-- Clangd
map('<leader>ls', ':e ~/.local/state/nvim/lsp.log<cr>', 'Open nvim lsp log')
