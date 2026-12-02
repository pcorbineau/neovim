return {
  'akinsho/toggleterm.nvim',
  version = '*',
  opts = {
    direction = 'float',
  },
  keys = function()
    local keymaps = require('config.keymaps')
    return {
      { keymaps.toggleterm, '<cmd>ToggleTerm<cr>', desc = 'toggle terminal' },
    }
  end,
}
