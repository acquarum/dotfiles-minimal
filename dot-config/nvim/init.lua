vim.loader.enable()

require 'core.options'
require 'core.keymaps'
require 'core.autocmds'
require 'core.diagnostics'
require 'core.lsp-autocmds'
require('vim._core.ui2').enable()

-- Built-in plugins
vim.cmd.packadd 'nvim.undotree'
vim.cmd.packadd 'nvim.difftool'
