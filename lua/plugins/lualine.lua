return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = 'VeryLazy',
  opts = function()
    local function gitsigns_diff()
      local gs = vim.b.gitsigns_status_dict
      if gs then
        return { added = gs.added, modified = gs.changed, removed = gs.removed }
      end
    end

    local function copilot_status()
      local ok, client = pcall(function()
        return vim.lsp.get_clients({ name = 'copilot', bufnr = 0 })[1]
      end)
      return ok and client ~= nil
    end

    -- Neovim 0.13 native multicursor (see |multicursor|).
    -- Each extmark in this namespace is an extra cursor next to the primary one.
    local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')

    local function multicursor_count()
      local ok, marks = pcall(vim.api.nvim_buf_get_extmarks, 0, mc_ns, 0, -1, { limit = 99 })
      return ok and #marks or 0
    end

    local colors = require('cyberdream.colors').default
    local function mode(color)
      return {
        a = { fg = colors.bg, bg = color, gui = 'bold' },
        b = { fg = colors.fg, bg = colors.bg_highlight },
        c = { fg = colors.fg, bg = 'NONE' },
      }
    end
    local theme = {
      normal = mode(colors.blue),
      insert = mode(colors.green),
      visual = mode(colors.magenta),
      replace = mode(colors.red),
      command = mode(colors.orange),
      terminal = mode(colors.cyan),
      inactive = mode(colors.grey),
    }

    return {
      options = {
        theme = theme,
        globalstatus = true,
        component_separators = '',
        section_separators = { left = '\u{e0b8}', right = '\u{e0ba}' },
        disabled_filetypes = { statusline = { 'neo-tree' } },
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = {
          { 'b:gitsigns_head', icon = '\u{e725}' },
          {
            'diff',
            source = gitsigns_diff,
            symbols = { added = '\u{f067} ', modified = '\u{f040} ', removed = '\u{f068} ' },
          },
        },
        lualine_c = {
          {
            'diagnostics',
            symbols = (function()
              local s = vim.diagnostic.severity
              local text = vim.diagnostic.config().signs.text
              return {
                error = text[s.ERROR],
                warn = text[s.WARN],
                info = text[s.INFO],
                hint = text[s.HINT],
              }
            end)(),
          },
          { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
          {
            'filename',
            path = 1,
            symbols = { modified = ' ●', readonly = ' \u{f023}', unnamed = '[No Name]' },
          },
        },
        lualine_x = {
          {
            function()
              local count = multicursor_count()
              return count > 0 and ('\u{f245} %d'):format(count) or ''
            end,
            color = { fg = colors.magenta },
          },
          {
            function()
              return '\u{f4b8}'
            end,
            cond = copilot_status,
            color = { fg = '#5ef1ff' },
          },
          {
            function()
              return require('lazy.status').updates()
            end,
            cond = function()
              return require('lazy.status').has_updates()
            end,
            color = { fg = '#ffbd5e' },
          },
          'lsp_status',
        },
        lualine_y = { 'encoding', 'fileformat', 'progress' },
        lualine_z = { 'location' },
      },
      extensions = { 'neo-tree', 'oil', 'toggleterm', 'trouble', 'lazy', 'mason' },
    }
  end,
}
