local M = {}

M.leader = ' ' -- <space> as leader
M.localleader = '\\'

-- Telescope
M.find_files = '<leader>ff'
M.live_grep = '<leader>fg'
M.find_all = '<leader>fa'
M.find_help = '<leader>fh'
M.find_buffer = '<leader>fb'
M.resume = '<leader>tr'

-- grug-far
M.find_and_replace = '<leader>fr'

-- LspAttach
M.go_to_definition = 'gd'
M.go_to_declaration = 'gD'
M.go_to_references = 'gr'
M.hover = 'K'
M.code_action = '<leader>ca'
M.workspace_diagnostics = '<leader>x'

-- ToggleTerm
M.toggleterm = '<leader>tt'
M.opencode = '<leader>to'
M.lazygit = '<leader>tg'

-- neo-tree
M.neotree = '<leader>e'

-- compile-mode
M.compile = '<leader>bb'
M.recompile = '<leader>br'

-- Neotest
M.run_test_nearest = '<leader>tn'
M.run_test_file = '<leader>tf'
M.run_test_workspace = '<leader>tw'
M.toggle_test_summary = '<leader>ts'

-- Comment word under cursor
M.comment_word = 'gcw'

-- Which-key
M.which_key = '<leader>?'

return M
