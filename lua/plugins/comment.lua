local keymaps = require('config.keymaps')

-- Return the start/end (1-based, inclusive) of the block comment around the cursor, if any
local function find_block_comment(line, col, left, right)
  local search = 1
  while true do
    local s = line:find(left, search, true)
    if not s then
      return
    end
    local e = line:find(right, s + #left, true)
    if not e then
      return
    end
    local stop = e + #right - 1
    if col >= s and col <= stop then
      return s, stop
    end
    search = stop + 1
  end
end

local function toggle_comment_word()
  local U = require('Comment.utils')
  local cstr = require('Comment.ft').get(vim.bo.filetype, U.ctype.blockwise) or vim.bo.commentstring
  local left, right = U.unwrap_cstr(cstr)
  left, right = vim.trim(left), vim.trim(right)

  if left ~= '' and right ~= '' then
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local s, stop = find_block_comment(vim.api.nvim_get_current_line(), col + 1, left, right)
    if s then
      -- Cursor is inside a block comment: select it and let Comment.nvim uncomment it
      vim.api.nvim_win_set_cursor(0, { row, s - 1 })
      vim.cmd('normal! v')
      vim.api.nvim_win_set_cursor(0, { row, stop - 1 })
      vim.api.nvim_feedkeys(vim.keycode('<Plug>(comment_toggle_blockwise_visual)'), 'mx', false)
      vim.api.nvim_win_set_cursor(0, { row, s - 1 })
      return
    end
  end

  vim.api.nvim_feedkeys(vim.keycode('<Plug>(comment_toggle_blockwise)iw'), 'm', false)
end

return {
  'numToStr/Comment.nvim',
  event = { 'BufReadPost', 'BufNewFile' },
  opts = {},
  keys = {
    { keymaps.comment_word, toggle_comment_word, desc = 'Toggle comment on word under cursor' },
  },
}
