vim.cmd [[let g:tmux_navigator_no_wrap = 1]]
vim.cmd [[let g:tmux_navigator_no_mappings = 1]]

vim.pack.add {
  'https://github.com/christoomey/vim-tmux-navigator',
}

local map = require('core.helpers').map

map('<A-k>', '<cmd>TmuxNavigateUp<cr>', { desc = 'Navigate to split window above', mode = { 'n', 'i', 'v', 't'} })
map('<A-j>', '<cmd>TmuxNavigateDown<cr>', { desc = 'Navigate to split window below', mode = { 'n', 'i', 'v', 't'} })
map('<A-h>', '<cmd>TmuxNavigateLeft<cr>', { desc = 'Navigate to split window to the left', mode = { 'n', 'i', 'v', 't'} })
map('<A-l>', '<cmd>TmuxNavigateRight<cr>', { desc = 'Navigate to split window to the right', mode = { 'n', 'i', 'v', 't'} })
