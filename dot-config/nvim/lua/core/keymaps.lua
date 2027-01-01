-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

local map = require('core.helpers').map

-- Disable the spacebar key's default behavior in Normal and Visual modes
map('<Space>', '<Nop>', { mode = { 'n', 'v' } })

-- ===== Appearance ===== --
map('<leader>lw', '<cmd>set wrap!<CR>', 'Toggle [l]ine [w]rapping')

-- ===== Navigation ===== --
map('<C-d>', '<C-d>zz', 'Scroll downwards by half a screen')
map('<C-u>', '<C-u>zz', 'Scroll upwards by half a screen')
map('n', 'nzzzv', 'Go to next search match')
map('N', 'Nzzzv', 'Go to previous search match')
map('<Tab>', '<cmd>bn<CR>', 'Swich to next open buffer')
map('<S-Tab>', '<cmd>bp<CR>', 'Swich to previous open buffer')
map('<leader>tn', '<cmd>tabn<CR>', 'Switch to next tabpage')
map('<leader>tp', '<cmd>tabp<CR>', 'Switch to previous tabpage')
map('<ESC>', [[<C-\><C-n>]], { desc = 'Terminal mode: return to normal mode', mode = 't' })

-- ===== Window management ===== --
map('<leader>\\', '<C-w>v', 'Split window vertically')
map('<leader>-', '<C-w>s', 'Split window horizontally')
map('<C-A-k>', function()
  if vim.fn.winnr() == vim.fn.winnr 'j' then
    vim.api.nvim_win_resize(0, -1, vim.api.nvim_win_get_height(0) + 1, { anchor = 'bottom' })
  else
    vim.api.nvim_win_resize(0, -1, vim.api.nvim_win_get_height(0) - 1, { anchor = 'top' })
  end
end, 'Resize window: move horizontal diveder up')
map('<C-A-j>', function()
  if vim.fn.winnr() == vim.fn.winnr 'j' and vim.fn.winnr() ~= vim.fn.winnr 'k' then
    vim.api.nvim_win_resize(0, -1, vim.api.nvim_win_get_height(0) - 1, { anchor = 'bottom' })
  else
    vim.api.nvim_win_resize(0, -1, vim.api.nvim_win_get_height(0) + 1, { anchor = 'top' })
  end
end, 'Resize window: move horizontal diveder down')
map('<C-A-h>', function()
  if vim.fn.winnr() == vim.fn.winnr 'l' then
    vim.api.nvim_win_resize(0, vim.api.nvim_win_get_width(0) + 1, -1, { anchor = 'right' })
  else
    vim.api.nvim_win_resize(0, vim.api.nvim_win_get_width(0) - 1, -1, { anchor = 'left' })
  end
end, 'Resize window: move vertical diveder left')
map('<C-A-l>', function()
  if vim.fn.winnr() == vim.fn.winnr 'l' and vim.fn.winnr() ~= vim.fn.winnr 'h' then
    vim.api.nvim_win_resize(0, vim.api.nvim_win_get_width(0) - 1, -1, { anchor = 'right' })
  else
    vim.api.nvim_win_resize(0, vim.api.nvim_win_get_width(0) + 1, -1, { anchor = 'left' })
  end
end, 'Resize window: move vertical diveder right')
map('<leader>wq', '<cmd>close<CR>', 'Close the current window')
map('<leader>to', '<cmd>tab split<CR>', 'Open new tabpage on current buffer')
map('<leader>tq', '<cmd>tabc<CR>', 'Close current tabpage')
map('<leader>ts', '<cmd>wincmd s | terminal<CR>', 'Open terminal in split window')
map('<leader>tw', '<cmd>terminal<CR>', 'Open terminal in current window')
map('<leader>bd', '<cmd>bd<CR>', 'Delete current buffer and close window')
map('<leader>nb', '<cmd>enew<CR>', 'Create new buffer')
map('<leader>u', '<cmd>Undotree<CR>', 'Open or close Undotree')
map('<leader>d', vim.diagnostic.open_float, 'Open floating [D]iagnostics')
map('<leader>q', vim.diagnostic.setloclist, 'Diagnostic [Q]uickfix list')
map('<leader>ls', '<cmd>e ~/.local/state/nvim/lsp.log<cr>', 'Open nvim lsp log')

-- ===== Editing ===== --
map('J', 'mzJ`z', 'Join lines without moving cursor')
map('<A-J>', '<cmd>m+<CR>==', 'Move line down')
map('<A-K>', '<cmd>m-2<CR>==', 'Move line up')
map('<A-J>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down', mode = 'v' })
map('<A-K>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up', mode = 'v' })
map('x', '"_x', 'Delete single character without copying into register')
map('p', '"_dP', { desc = 'Paste without replacing yanked text', mode = 'v' })
map('<leader>p', 'p', { desc = 'Paste and repace yanked text', mode = 'v' })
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

-- ===== Plugins ===== --
map(
  '<leader>vps',
  function() vim.pack.update(nil, { offline = true }) end,
  'Inspect installed packages and pending updates'
)
map('<leader>vpu', vim.pack.update, 'Update all packages')
