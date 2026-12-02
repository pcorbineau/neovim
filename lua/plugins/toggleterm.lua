local terminals = {}

local function toggle(name)
  return function()
    terminals[name]:toggle()
  end
end

return {
  'akinsho/toggleterm.nvim',
  version = '*',
  opts = {
    direction = 'float',
  },
  config = function(_, opts)
    require('toggleterm').setup(opts)

    local Terminal = require('toggleterm.terminal').Terminal

    terminals.opencode = Terminal:new({
      cmd = 'opencode',
      direction = 'float',
      hidden = true,
      close_on_exit = true,
      on_open = function()
        vim.cmd('startinsert!')
      end,
    })

    terminals.lazygit = Terminal:new({
      cmd = 'lazygit',
      direction = 'float',
      hidden = true,
      close_on_exit = true,
    })
  end,
  keys = function()
    local keymaps = require('config.keymaps')
    return {
      { keymaps.toggleterm, '<cmd>ToggleTerm<cr>', desc = 'Toggle terminal' },
      { keymaps.opencode, toggle('opencode'), desc = 'Toggle opencode' },
      { keymaps.lazygit, toggle('lazygit'), desc = 'Toggle lazygit' },
    }
  end,
}
