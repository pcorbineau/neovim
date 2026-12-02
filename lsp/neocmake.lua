return {
  init_options = {
    format = { enable = false },
  },
  on_init = function(client)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,
  root_dir = require('config.templates').root_dir({ 'CMakeLists.txt', '.git', 'build', 'cmake' }),
}
