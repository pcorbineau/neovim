local terminals = {}

local specs = {
  opencode = { cmd = 'opencode' },
  lazygit = { cmd = 'lazygit' },
}

local function get_terminal(name)
  if not terminals[name] then
    local Terminal = require('toggleterm.terminal').Terminal
    terminals[name] = Terminal:new(vim.tbl_extend('force', {
      direction = 'float',
      hidden = true,
      close_on_exit = true,
      on_open = function(term)
        vim.cmd('startinsert!')
        vim.keymap.set('t', '<C-q>', function()
          term:toggle()
        end, { buffer = term.bufnr, desc = 'Close ' .. name })
      end,
    }, specs[name]))
  end
  return terminals[name]
end

local function toggle(name)
  return function()
    get_terminal(name):toggle()
  end
end

return {
  'akinsho/toggleterm.nvim',
  version = '*',
  opts = {
    direction = 'float',
  },
  keys = function()
    local keymaps = require('config.keymaps')
    return {
      { keymaps.toggleterm, '<cmd>ToggleTerm<cr>', desc = 'Toggle terminal' },
      { keymaps.opencode, toggle('opencode'), desc = 'Toggle opencode' },
      { keymaps.lazygit, toggle('lazygit'), desc = 'Toggle lazygit' },
    }
  end,
}
