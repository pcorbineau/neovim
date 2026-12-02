local keymaps = require('config.keymaps')
local key_list = {
  {
    keymap = keymaps.go_to_definition,
    func = vim.lsp.buf.definition,
    desc = 'go to definition',
    capability = 'textDocument/definition',
    modes = { 'n' },
  },
  {
    keymap = keymaps.go_to_declaration,
    func = vim.lsp.buf.declaration,
    desc = 'go to declaration',
    capability = 'textDocument/declaration',
    modes = { 'n' },
  },
  {
    keymap = keymaps.go_to_references,
    func = vim.lsp.buf.references,
    desc = 'go to references',
    capability = 'textDocument/references',
    modes = { 'n' },
  },
  {
    keymap = keymaps.hover,
    func = vim.lsp.buf.hover,
    desc = 'hover',
    capability = 'textDocument/hover',
    modes = { 'n' },
  },
  {
    keymap = keymaps.code_action,
    func = vim.lsp.buf.code_action,
    desc = 'code action',
    capability = 'textDocument/codeAction',
    modes = { 'n', 'v' },
  },
}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    local bufnr = ev.buf
    for _, key in ipairs(key_list) do
      local capability_supported = false
      if type(key.capability) == 'string' then
        capability_supported = client:supports_method(key.capability)
      elseif type(key.capability) == 'function' then
        capability_supported = key.capability(client)
      end

      if capability_supported then
        if key.keymap then
          vim.keymap.set(key.modes, key.keymap, key.func, { buffer = bufnr, desc = key.desc })
        else
          key.func(bufnr)
        end
      end
    end
  end,
})

-- Workspace diagnostics are only triggered on demand.
-- Uses native 'workspace/diagnostic' if supported, else 'workspace-diagnostics.nvim'.
vim.keymap.set('n', keymaps.workspace_diagnostics, function()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients({ bufnr = bufnr })
  if #clients == 0 then
    vim.notify('No LSP client attached', vim.log.levels.WARN)
    return
  end
  for _, client in ipairs(clients) do
    if client:supports_method('workspace/diagnostic', bufnr) then
      vim.lsp.buf.workspace_diagnostics({ client_id = client.id })
    else
      local ok, workspace_diagnostics = pcall(require, 'workspace-diagnostics')
      if ok then
        workspace_diagnostics.populate_workspace_diagnostics(client, bufnr)
      end
    end
  end
end, { desc = 'workspace diagnostics' })
