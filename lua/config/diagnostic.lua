vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = {
    current_line = true,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '\u{f057} ',
      [vim.diagnostic.severity.WARN] = '\u{f071} ',
      [vim.diagnostic.severity.INFO] = '\u{f05a} ',
      [vim.diagnostic.severity.HINT] = '󰌶 ',
    },
  },
})

-- Hide virtual_text on the cursor line (virtual_lines shows it there instead)
local vt = vim.diagnostic.handlers.virtual_text

vim.diagnostic.handlers.virtual_text = {
  show = function(namespace, bufnr, diagnostics, opts)
    local win = vim.fn.bufwinid(bufnr)
    local lnum = win ~= -1 and (vim.api.nvim_win_get_cursor(win)[1] - 1) or -1
    local filtered = vim.tbl_filter(function(d)
      return d.lnum ~= lnum
    end, diagnostics)
    vt.show(namespace, bufnr, filtered, opts)
  end,
  hide = vt.hide,
}

vim.api.nvim_create_autocmd({ 'CursorMoved', 'DiagnosticChanged' }, {
  group = vim.api.nvim_create_augroup('diagnostic_vt_not_current_line', { clear = true }),
  callback = function(args)
    local bufnr = args.buf
    local line = vim.api.nvim_win_get_cursor(0)[1]
    if args.event == 'CursorMoved' and vim.b[bufnr].diag_vt_line == line then
      return
    end
    vim.b[bufnr].diag_vt_line = line
    if args.event == 'CursorMoved' then
      vim.diagnostic.show(nil, bufnr)
    end
  end,
})
