-- telescope-fzf-native is a C extension that has to be compiled at install
-- time. There is no single build tool available everywhere, so pick one that
-- exists on this machine and skip the plugin when there is none (Telescope
-- then simply uses its default Lua sorter).
local function executable(cmd)
  return vim.fn.executable(cmd) == 1
end

local function fzf_build_command()
  -- The upstream Makefile hardcodes `CC = gcc`, so only use Make when GCC is
  -- available (on macOS `gcc` is the usual Clang shim).
  if executable('gcc') then
    if executable('make') then
      return 'make'
    end
    if executable('mingw32-make') then
      return 'mingw32-make'
    end
  end

  -- CMake is the portable route: it finds MSVC on Windows by itself, so it
  -- works from a plain cmd.exe without a Visual Studio environment.
  if executable('cmake') then
    return 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release'
      .. ' && cmake --build build --config Release --target install'
  end
end

local fzf_build = fzf_build_command()

local dependencies = {
  'nvim-lua/plenary.nvim',
}

if fzf_build then
  dependencies[#dependencies + 1] = {
    'nvim-telescope/telescope-fzf-native.nvim',
    build = fzf_build,
  }
end

return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = dependencies,
  opts = {},
  config = function(_, opts)
    local telescope = require('telescope')
    telescope.setup(opts)

    -- Guarded: the extension can still be missing if the native build failed.
    if fzf_build then
      pcall(telescope.load_extension, 'fzf')
    end
  end,
  keys = function()
    local keymaps = require('config.keymaps')
    local telescope = require('telescope.builtin')
    return {
      {
        keymaps.find_files,
        telescope.find_files,
        { desc = 'find files' },
      },
      {
        keymaps.live_grep,
        telescope.live_grep,
        { desc = 'live_grep' },
      },
      {
        keymaps.find_all,
        function()
          telescope.find_files({ hidden = true, no_ignore = true })
        end,
        { desc = 'find all files' },
      },
      {
        keymaps.find_buffer,
        telescope.buffers,
        { desc = 'find buffer' },
      },
      {
        keymaps.find_help,
        telescope.help_tags,
        { desc = 'find help documentation' },
      },
      {
        keymaps.resume,
        telescope.resume,
        { desc = 'resume telescope' },
      },
    }
  end,
}
