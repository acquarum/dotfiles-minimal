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
map('<C-A-[>', [[<C-\><C-n>]], { desc = 'Terminal mode: return to normal mode', mode = 't' })

-- ===== Window management ===== --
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
map('<leader>tn', '<cmd>tabnew .<CR>', 'Open new tabpage')
map('<leader>tc', '<cmd>tabc<CR>', 'Close current tabpage')
map('<leader>bn', '<cmd>enew<CR>', 'Create new buffer in current working directory')
map('<leader>bc', '<cmd>bd<CR>', 'Delete current buffer and close window')
map('<leader>ts', '<C-w>s<cmd>terminal<CR>', 'Open terminal buffer in split window below')
map('<leader>tt', '<cmd>tab terminal<CR>', 'Open terminal buffer in new tabpage')
map('<leader>ll', '<cmd>tab log lsp<CR>', 'Open nvim lsp log in new tabpage')
map('<leader>u', '<cmd>Undotree<CR>', 'Toggle Undotree')
map('<leader>d', vim.diagnostic.open_float, 'Open floating [D]iagnostics')
map('<leader>q', vim.diagnostic.setloclist, 'Diagnostic [Q]uickfix list')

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
