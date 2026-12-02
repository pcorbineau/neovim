return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
  },
  keys = function()
    local keymaps = require('config.keymaps')
    local which_key = require('which-key')
    return {
      {
        keymaps.which_key,
        function()
          which_key.show({ global = false })
        end,
        desc = 'Buffer Local Keymaps (which-key)',
      },
    }
  end,
}
