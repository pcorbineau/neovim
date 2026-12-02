-- Helpers to ignore template files (e.g. CMake configure_file *.in)
local M = {}

function M.is_template(path)
  return path:match('%.in$') ~= nil
end

-- Build an LSP `root_dir` that skips template files
function M.root_dir(markers)
  return function(bufnr, on_dir)
    if M.is_template(vim.api.nvim_buf_get_name(bufnr)) then
      return
    end
    local root = vim.fs.root(bufnr, markers)
    if root then
      on_dir(root)
    end
  end
end

-- Drop template files from a list of paths
function M.filter(paths)
  return vim.tbl_filter(function(path)
    return not M.is_template(path)
  end, paths)
end

return M
