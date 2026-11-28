vim.pack.add {
  'https://github.com/nvim-lua/plenary.nvim',
  {
    src = 'https://github.com/nvim-telescope/telescope-fzf-native.nvim',
    name = 'telescope-fzf-native',
  },
  'https://github.com/nvim-telescope/telescope-ui-select.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
}

require('telescope').setup {
  -- You can put your default mappings / updates / etc. in here
  --  All the info you're looking for is in `:help telescope.setup()`
  defaults = {
    mappings = {
      i = {
        ['<C-k>'] = require('telescope.actions').move_selection_previous, -- move to prev result
        ['<C-j>'] = require('telescope.actions').move_selection_next,     -- move to next result
        ['<C-l>'] = require('telescope.actions').select_default,          -- open file
      },
    },
  },
  pickers = {
    find_files = {
      file_ignore_patterns = { '^.hg/', '^node_modules/', '^.git/', '^.venv/' },
      hidden = true,
      follow = true,
      no_ignore = true,
    },
    live_grep = {
      file_ignore_patterns = { '^.hg/', '^node_modules/', '^.git/', '^.venv/' },
      additional_args = { '--hidden', '--follow' },
      no_ignore = true,
    },
    grep_string = {
      file_ignore_patterns = { '^.hg/', '^node_modules/', '^.git/', '^.venv/' },
      additional_args = { '--hidden', '--follow' },
      no_ignore = true,
    }
  },
  extensions = {
    ['ui-select'] = {
      require('telescope.themes').get_dropdown(),
    },
    ['fzf'] = {
      fuzzy = true,                   -- false will only do exact matching
      override_generic_sorter = true, -- override the generic sorter
      override_file_sorter = true,    -- override the file sorter
      case_mode = 'smart_case',       -- or "ignore_case" or "respect_case"
      -- the default case_mode is "smart_case"
    },
  },
}

-- Enable Telescope extensions if they are installed
require('telescope').load_extension 'fzf'
require('telescope').load_extension 'ui-select'

local map = require('core.helpers').map

-- See `:help telescope.builtin`
local builtin = require 'telescope.builtin'
map('<leader>sh', builtin.help_tags, 'Telescope: [s]earch [h]elp')
map('<leader>sk', builtin.keymaps, 'Telescope: [s]earch [k]eymaps')
map('<leader>sf', builtin.find_files, 'Telescope: [s]earch [f]iles in current neovim directory')
map('<leader>sp', builtin.builtin, 'Telescope: [s]earch Telescope built-in [p]ickers')
map('<leader>sd', builtin.diagnostics, 'Telescope: [s]earch [d]iagnostics')
map('<leader>sr', builtin.oldfiles, 'Telescope: [s]earch [r]ecent files')
map('<leader>sc', builtin.commands, 'Telescope: [s]earch [c]ommands')
map('<leader>so', builtin.buffers, 'Telescope: [s]earch [o]pen files')
map('<leader>fw', builtin.grep_string, 'Telescope: [f]ind current [w]ord')
map('<leader>lg', builtin.live_grep, 'Telescope: [l]ive [g]rep workspace files')

-- This runs on LSP attach per buffer (see main LSP attach function in 'neovim/nvim-lspconfig' config for more info,
-- it is better explained there). This allows easily switching between pickers if you prefer using something else!
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
  callback = function(event)
    local buf = event.buf

    -- Find references for the word under your cursor.
    map(
      'grr',
      builtin.lsp_references,
      { buffer = buf, desc = 'Telescope: [g]oto [r]eferences' }
    )

    -- Jump to the implementation of the word under your cursor.
    -- Useful when your language has ways of declaring types without an actual implementation.
    map(
      'gri',
      builtin.lsp_implementations,
      { buffer = buf, desc = 'Telescope: [g]oto [i]mplementation' }
    )

    -- Jump to the definition of the word under your cursor.
    -- This is where a variable was first declared, or where a function is defined, etc.
    -- To jump back, press <C-t>.
    map(
      'grd',
      builtin.lsp_definitions,
      { buffer = buf, desc = 'Telescope: [g]oto [d]efinition' }
    )

    -- Fuzzy find all the symbols in your current document.
    -- Symbols are things like variables, functions, types, etc.
    map(
      'gO',
      builtin.lsp_document_symbols,
      { buffer = buf, desc = 'Telescope: open Document Symbols' }
    )

    -- Fuzzy find all the symbols in your current workspace.
    -- Similar to document symbols, except searches over your entire project.
    map(
      'gW',
      builtin.lsp_dynamic_workspace_symbols,
      { buffer = buf, desc = 'Telescope: open [w]orkspace Symbols' }
    )

    -- Jump to the type of the word under your cursor.
    -- Useful when you're not sure what type a variable is and you want to see
    -- the definition of its *type*, not where it was *defined*.
    map(
      'grt',
      builtin.lsp_type_definitions,
      { buffer = buf, desc = 'Telescope: [g]oto [t]ype Definition' }
    )
  end,
})

-- Search through linux man pages
map(
  '<leader>sm',
  function()
    builtin.man_pages {
      sections = { 'ALL' },
    }
  end,
  'Telescope: [s]earch [m]an pages'
)

-- Slightly advanced example of overriding default behavior and theme
map('<leader>/', function()
  -- You can pass additional configuration to Telescope to change the theme, layout, etc.
  builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, 'Telescope: fuzzy find in current buffer')

-- It's also possible to pass additional configuration options.
--  See `:help telescope.builtin.live_grep()` for information about particular keys
map(
  '<leader>go',
  function()
    builtin.live_grep {
      grep_open_files = true,
      prompt_title = 'Live Grep in Open Files',
    }
  end,
  'Telescope: [g]rep in [o]pen files'
)

-- Shortcut for searching your Neovim configuration files
map(
  '<leader>sn',
  function() builtin.find_files { cwd = vim.fn.stdpath 'config' } end,
  'Telescope: [s]earch [n]eovim files'
)
