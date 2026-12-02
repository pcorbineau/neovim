---@brief
---
--- Lua language server configured for Neovim development.
---
--- https://github.com/luals/lua-language-server
---

---@type vim.lsp.Config
return {
  cmd = { 'lua-language-server' },

  filetypes = { 'lua' },

  root_markers = {
    '.emmyrc.json',
    '.luarc.json',
    '.luarc.jsonc',
    '.luacheckrc',
    '.stylua.toml',
    'stylua.toml',
    'selene.toml',
    'selene.yml',
    '.git',
  },

  on_init = function(client)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false

    if client.workspace_folders then
      local root = client.workspace_folders[1].name

      -- Only apply Neovim-specific settings to your
      -- Neovim configuration, not unrelated Lua projects.
      if
        root ~= vim.fn.stdpath('config')
        and (vim.uv.fs_stat(root .. '/.luarc.json') or vim.uv.fs_stat(root .. '/.luarc.jsonc'))
      then
        return
      end
    end

    local lua = client.config.settings.Lua

    -- Preserve existing settings while adding Neovim support.
    client.config.settings.Lua = vim.tbl_deep_extend('force', lua, {
      runtime = {
        version = 'LuaJIT',
        path = {
          'lua/?.lua',
          'lua/?/init.lua',
        },
      },

      workspace = {
        checkThirdParty = false,

        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath('data') .. '/lazy',
        },
      },

      telemetry = {
        enable = false,
      },

      completion = {
        callSnippet = 'Replace',
      },

      hint = {
        enable = true,
        semicolon = 'Disable',
      },

      codeLens = {
        enable = true,
      },
    })
  end,

  settings = {
    Lua = {
      format = { enable = false },
    },
  },
}
