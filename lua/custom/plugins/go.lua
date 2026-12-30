-- Go: parsers, format + imports on save, golangci-lint and debugging.
-- gopls itself is configured in lua/custom/servers.lua.
require('nvim-treesitter').install { 'go', 'gomod', 'gosum', 'gowork' }

local group = vim.api.nvim_create_augroup('custom-go', { clear = true })

-- Go indents with tabs: show them 4 columns wide (the file itself is unaffected)
vim.api.nvim_create_autocmd('FileType', {
  group = group,
  pattern = { 'go', 'gomod', 'gowork' },
  callback = function()
    vim.bo.expandtab = false
    vim.bo.tabstop = 4
    vim.bo.shiftwidth = 0 -- follow tabstop
  end,
})

-- goimports = gofmt + add/remove imports
require('conform').formatters_by_ft.go = { 'goimports' }
vim.api.nvim_create_autocmd('BufWritePre', {
  group = group,
  pattern = '*.go',
  callback = function(ev) require('conform').format { bufnr = ev.buf, timeout_ms = 2000 } end,
})

-- Only lint projects that ship their own golangci-lint config
vim.pack.add { 'https://github.com/mfussenegger/nvim-lint' }
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufWritePost' }, {
  group = group,
  pattern = '*.go',
  callback = function(ev)
    if vim.fn.executable 'golangci-lint' == 0 then return end
    if not vim.fs.root(ev.buf, { '.golangci.yml', '.golangci.yaml', '.golangci.toml', '.golangci.json' }) then return end
    require('lint').try_lint('golangcilint', { cwd = vim.fs.root(ev.buf, 'go.mod') })
  end,
})

-- Debugging (nvim-dap, dap-ui and dap-go come from kickstart)
require 'kickstart.plugins.debug'
local map = vim.keymap.set
map('n', '<F10>', function() require('dap').step_over() end, { desc = 'Debug: Step Over' })
map('n', '<F11>', function() require('dap').step_into() end, { desc = 'Debug: Step Into' })
map('n', '<F12>', function() require('dap').step_out() end, { desc = 'Debug: Step Out' })
map('n', '<leader>dr', function() require('dap').repl.open() end, { desc = '[D]ebug [R]EPL' })
map('n', '<leader>dl', function() require('dap').run_last() end, { desc = '[D]ebug run [L]ast' })
map('n', '<leader>dt', function() require('dap-go').debug_test() end, { desc = '[D]ebug Go [T]est under cursor' })
