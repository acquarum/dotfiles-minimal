vim.pack.add {
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/nvim-treesitter/nvim-treesitter-context'
}

require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site'
}

-- Install basic parsers if not already available (wait at most 5 minutes)
require('nvim-treesitter').install({
  'lua',
  'python',
  'c',
  'make',
  'bash',
  'zsh',
  'json',
  'gitignore',
  'yaml',
  'toml',
  'vim',
  'vimdoc',
  'luadoc'
}):wait(300000)

local available_parsers = require('nvim-treesitter').get_available()

-- Enable tree-sitter features
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Enable tree-sitter features if available',
  callback = function(args)
    local buf, filetype = args.buf, args.match

    -- Check if there's a language registered for <FileType>
    local language = vim.treesitter.language.get_lang(filetype)
    if not language then
      return
    end

    -- Check if a parser is installed, otherwise ask the user if they want to install it
    if
        not vim.tbl_contains(require('nvim-treesitter').get_installed 'parsers', language)
        and vim.tbl_contains(available_parsers, language)
    then
      local choice = vim.fn.confirm(
        ('No parser found for language \'%s\'. Do you want to install it?'):format(language),
        "&Yes\n&No\n&Cancel"
      )
      if choice == 1 then
        require('nvim-treesitter').install(language):wait(60000) -- Wait at most one minute
      end
    end

    -- Check if a parser exists and load it if it does
    if not vim.treesitter.language.add(language) then
      return
    end

    -- Enable syntax highlighting and other treesitter features
    vim.treesitter.start(buf, language)

    -- Enable treesitter based folds
    -- For more info on folds see `:help folds`
    vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo[0][0].foldmethod = 'expr'

    -- Enable tree-sitter based indentation, if available
    if vim.treesitter.query.get(language, 'indents') ~= nil then
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})

require 'treesitter-context'.setup {
  enable = true,            -- Enable this plugin (Can be enabled/disabled later via commands)
  multiwindow = false,      -- Enable multiwindow support.
  max_lines = 0,            -- How many lines the window should span. Values <= 0 mean no limit.
  min_window_height = 0,    -- Minimum editor window height to enable context. Values <= 0 mean no limit.
  line_numbers = true,
  multiline_threshold = 20, -- Maximum number of lines to show for a single context
  trim_scope = 'outer',     -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
  mode = 'cursor',          -- Line used to calculate context. Choices: 'cursor', 'topline'
  -- Separator between context and content. Should be a single character string, like '-'.
  -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
  separator = nil,
  zindex = 20,     -- The Z-index of the context window
  on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
}
