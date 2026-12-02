return {
  'nvim-neo-tree/neo-tree.nvim',
  branch = 'v3.x',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  cmd = 'Neotree',
  init = function()
    vim.api.nvim_create_autocmd('VimEnter', {
      callback = function()
        vim.cmd('Neotree show')
      end,
    })
    -- neo-tree buffers can't be restored from sessions (e.g. :restart): E95
    if vim.fn.exists('##SessionWritePre') == 1 then
      vim.api.nvim_create_autocmd('SessionWritePre', {
        callback = function()
          if package.loaded['neo-tree'] then
            vim.cmd('Neotree close')
          end
        end,
      })
    end
    vim.api.nvim_create_autocmd('SessionLoadPost', {
      callback = function()
        vim.cmd('Neotree show')
      end,
    })
  end,
  keys = function()
    local keymaps = require('config.keymaps')
    return {
      { keymaps.neotree, '<cmd>Neotree toggle<cr>', desc = 'toggle file explorer' },
    }
  end,
  opts = {
    close_if_last_window = true,
    filesystem = {
      follow_current_file = { enabled = true },
      use_libuv_file_watcher = true,
      hijack_netrw_behavior = 'disabled', -- leave directory buffers to oil
      filtered_items = {
        hide_dotfiles = false,
        hide_gitignored = false,
      },
    },
    window = {
      width = 35,
    },
  },
}
