return {
  'scottmckendry/cyberdream.nvim',
  lazy = false,
  priority = 1000,
  opts = {
    transparent = true,
    italic_comments = true,
  },
  config = function(_, opts)
    local cyberdream = require('cyberdream')
    cyberdream.setup(opts)
    vim.cmd('colorscheme cyberdream')
  end,
}
