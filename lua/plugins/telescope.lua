return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    -- optional but recommended
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  },
  keys = function()
    local keymaps = require('config.keymaps')
    local telescope = require('telescope.builtin')
    return {
      { keymaps.find_files,  telescope.find_files,                                                     { desc = 'find files' } },
      { keymaps.live_grep,   telescope.live_grep,                                                      { desc = 'live_grep' } },
      { keymaps.find_all,    function() telescope.find_files({ hidden = true, no_ignore = true }) end, { desc = 'find all files' } },
      { keymaps.find_buffer, telescope.buffers,                                                        { desc = 'find buffer' } },
      { keymaps.find_help,   telescope.help_tags,                                                      { desc = 'find help documentation' } },
      { keymaps.resume,      telescope.resume,                                                         { desc = 'resume telescope' } },
    }
  end,
}
