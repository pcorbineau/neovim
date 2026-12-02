return {
  capabilities = {
    general = {
      positionEncodings = { 'utf-16' },
    },
  },
  root_dir = require('config.templates').root_dir({
    '.clangd',
    'compile_commands.json',
    'compile_flags.txt',
    '.git',
  }),
}
