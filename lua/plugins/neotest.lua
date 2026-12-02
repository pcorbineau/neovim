local neotest_ns = vim.api.nvim_create_namespace('neotest')
vim.diagnostic.config({
  virtual_text = {
    format = function(diagnostic)
      -- Convert newlines, tabs and whitespaces into a single whitespace
      -- for improved virtual text readability
      local message = diagnostic.message:gsub('[\r\n\t%s]+', ' ')
      return message
    end,
  },
}, neotest_ns)

return {
  'nvim-neotest/neotest',
  dependencies = {
    'nvim-neotest/nvim-nio',
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
    'orjangj/neotest-ctest',
  },
  config = function()
    -- Workaround: newer tree-sitter no longer matches an optional node between anchors
    -- (`. (identifier) ? @test.fixture .`), so catch2 tests are never discovered.
    -- Split it into one pattern without fixture and one with a mandatory fixture.
    local catch2 = require('neotest-ctest.framework.catch2')
    if not catch2._patched_query then
      local q = catch2.tests_query
      local without_fixture = q:gsub('%.%s*%(identifier%)%s*%?%s*@test%.fixture%s*', '')
      local with_fixture =
        q:gsub('%(identifier%)%s*%?%s*@test%.fixture', '(identifier) @test.fixture')
      -- drop the namespace-only pattern (first one) from the second copy to avoid duplicates
      with_fixture = with_fixture:gsub('^%s*;; query.-;; query', ';; query', 1)
      catch2.tests_query = without_fixture .. '\n' .. with_fixture
      catch2._patched_query = true
    end

    require('neotest').setup({
      adapters = {
        require('neotest-ctest').setup({}),
      },
    })
  end,
  keys = function()
    local keymaps = require('config.keymaps')
    local group = vim.api.nvim_create_augroup('NeotestBuildThenRun', { clear = true })
    local build_then_run_fn = function(fn)
      local ok = pcall(require, 'compile-mode')
      if not ok then
        fn()
        return
      end
      -- remember where we were: compile-mode may move focus to its buffer
      local win = vim.api.nvim_get_current_win()
      -- clear any listener left over from a previous (failed/interrupted) build
      vim.api.nvim_clear_autocmds({ group = group })
      vim.api.nvim_create_autocmd('User', {
        group = group,
        pattern = 'CompilationFinished',
        once = true,
        callback = function(ev)
          local code = (ev.data or {}).code
          if code ~= 0 then
            return
          end
          vim.schedule(function()
            if vim.api.nvim_win_is_valid(win) then
              vim.api.nvim_win_call(win, fn)
            else
              fn()
            end
          end)
        end,
      })
      vim.cmd('Recompile')
    end
    return {
      {
        keymaps.run_test_nearest,
        function()
          build_then_run_fn(function()
            require('neotest').run.run()
          end)
        end,
        desc = 'run nearest test',
      },
      {
        keymaps.run_test_file,
        function()
          local file = vim.fn.expand('%:p')
          build_then_run_fn(function()
            require('neotest').run.run(file)
          end)
        end,
        desc = 'run tests in current file',
      },
      {
        keymaps.run_test_workspace,
        function()
          build_then_run_fn(function()
            require('neotest').run.run(vim.uv.cwd())
          end)
        end,
        desc = 'run tests in workspace',
      },
      {
        keymaps.toggle_test_summary,
        function()
          require('neotest').summary.toggle()
        end,
        desc = 'toggle test summary',
      },
    }
  end,
}
