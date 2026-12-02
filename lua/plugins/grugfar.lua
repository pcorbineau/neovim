return {
  'MagicDuck/grug-far.nvim',
  opts = {},
  keys = function()
    local keymaps = require('config.keymaps')
    local grugfar = require('grug-far')
    return {
      { keymaps.find_and_replace, grugfar.open, mode = { 'n' }, { desc = 'find and replace' } },
      {
        keymaps.find_and_replace,
        function()
          grugfar.open({
            visualSelectionUsage = 'operate-within-range',
          })
        end,
        mode = { 'v' },
        { desc = 'find and replace' },
      },
    }
  end,
}
