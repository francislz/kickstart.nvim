-- Personal options and keymaps
vim.o.number = false
vim.o.relativenumber = true

-- Indent with 2 spaces by default. guess-indent still follows the style of existing
-- files, and filetypes that require tabs (Go, Makefile) keep them.
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2

-- Show tabs as blank space instead of kickstart's '»'
vim.opt.listchars:append { tab = '  ' }

local map = vim.keymap.set
map('n', '<leader>s', '<cmd>wincmd s<cr>', { desc = '[S]plit horizontal / Search' })
map('n', '<leader>v', '<cmd>wincmd v<cr>', { desc = 'Split [V]ertical' })
map('n', '<leader>ef', '<cmd>LspEslintFixAll<cr>', { desc = '[E]slint [F]ix all' })

-- LSP keymaps under <leader>. The built-in gr* ones from kickstart keep working too.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('custom-lsp-attach', { clear = true }),
  callback = function(event)
    local builtin = require 'telescope.builtin'
    local function lmap(keys, func, desc, mode) map(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc }) end
    lmap('<leader>rn', vim.lsp.buf.rename, '[R]e[n]ame')
    lmap('<leader>ca', vim.lsp.buf.code_action, '[C]ode [A]ction', { 'n', 'x' })
    lmap('<leader>gr', builtin.lsp_references, '[G]oto [R]eferences')
    lmap('<leader>gi', builtin.lsp_implementations, '[G]oto [I]mplementation')
    lmap('<leader>gd', builtin.lsp_definitions, '[G]oto [D]efinition')
    lmap('<leader>gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')
    lmap('<leader>gtd', builtin.lsp_type_definitions, '[G]oto [T]ype [D]efinition')
    lmap('<leader>od', builtin.lsp_document_symbols, '[O]pen [D]ocument symbols')
    lmap('<leader>ow', builtin.lsp_dynamic_workspace_symbols, '[O]pen [W]orkspace symbols')
  end,
})
