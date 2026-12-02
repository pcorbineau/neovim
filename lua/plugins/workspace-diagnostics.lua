return {
  'artemave/workspace-diagnostics.nvim',
  opts = {
    workspace_files = function()
      local git_path = vim.fn.systemlist('git rev-parse --show-toplevel')[1]
      local files = vim.fn.split(vim.fn.system('git ls-files ' .. git_path), '\n')
      return require('config.templates').filter(files)
    end,
  },
}
