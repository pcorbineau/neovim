return {
  'ej-shafran/compile-mode.nvim',
  version = '^5.0.0',
  event = 'VeryLazy',
  dependencies = { 'nvim-lua/plenary.nvim' },
  -- compile-mode reads vim.g.compile_mode when it is first required,
  -- so it must be set in `init` (before load), not in `config`.
  init = function()
    vim.g.compile_mode = {
      default_command = '',
      recompile_no_fail = true,
    }

    vim.api.nvim_create_autocmd('User', {
      group = vim.api.nvim_create_augroup('CompileModeAutoClose', { clear = true }),
      pattern = 'CompilationFinished',
      callback = function(ev)
        if (ev.data or {}).code == 0 then
          vim.schedule(function()
            require('compile-mode').close_buffer()
          end)
        end
      end,
    })
  end,
  keys = function()
    local keymaps = require('config.keymaps')
    return {
      { keymaps.compile,   '<cmd>Compile<cr>',   desc = 'Compile Mode' },
      { keymaps.recompile, '<cmd>Recompile<cr>', desc = 'Recompile' },
    }
  end,
}
