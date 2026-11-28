
require('core.helpers').map(
  '<leader>sf',
  function()
    require('telescope.builtin').find_files {
      cwd = require('oil').get_current_dir(),
    }
  end,
  { desc = 'Oil: [S]earch [f]iles in oil current directory', buffer = 0, nowait = true }
)
