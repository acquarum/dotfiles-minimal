vim.g.tmux_navigator_no_wrap = 1
vim.g.tmux_navigator_no_mappings = 1

vim.pack.add {
  'https://github.com/christoomey/vim-tmux-navigator',
}

local map = require('core.helpers').map

map(
  '<A-k>',
  '<cmd>TmuxNavigateUp<cr>',
  'Navigate to split window above'
)
map(
  '<A-j>',
  '<cmd>TmuxNavigateDown<cr>',
  'Navigate to split window below'
)
map(
  '<A-h>',
  '<cmd>TmuxNavigateLeft<cr>',
  'Navigate to split window to the left'
)
map(
  '<A-l>',
  '<cmd>TmuxNavigateRight<cr>',
  'Navigate to split window to the right'
)
