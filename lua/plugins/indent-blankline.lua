return {
  'lukas-reineke/indent-blankline.nvim',
  main = 'ibl',
  event = { 'BufReadPost', 'BufNewFile' },
  config = function()
    local highlight = {
      'RainbowRed',
      'RainbowYellow',
      'RainbowBlue',
      'RainbowOrange',
      'RainbowGreen',
      'RainbowViolet',
      'RainbowCyan',
    }

    local hooks = require('ibl.hooks')
    -- Re-create the highlight groups whenever the colorscheme changes
    hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
      vim.api.nvim_set_hl(0, 'RainbowRed', { fg = '#5A3A3E' })
      vim.api.nvim_set_hl(0, 'RainbowYellow', { fg = '#5C5340' })
      vim.api.nvim_set_hl(0, 'RainbowBlue', { fg = '#34495C' })
      vim.api.nvim_set_hl(0, 'RainbowOrange', { fg = '#594636' })
      vim.api.nvim_set_hl(0, 'RainbowGreen', { fg = '#40523A' })
      vim.api.nvim_set_hl(0, 'RainbowViolet', { fg = '#4E3A5A' })
      vim.api.nvim_set_hl(0, 'RainbowCyan', { fg = '#33504F' })
    end)

    require('ibl').setup({
      indent = { char = '▏', highlight = highlight },
      scope = { enabled = true },
    })
  end,
}
