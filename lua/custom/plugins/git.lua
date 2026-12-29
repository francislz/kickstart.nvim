-- Fugitive, with the keymaps from the old vim-config
vim.pack.add { 'https://github.com/tpope/vim-fugitive' }

vim.keymap.set('n', '<leader>gg', '<cmd>Git<cr>', { desc = '[G]it status' })
vim.keymap.set('n', '<leader>gc', '<cmd>Git commit<cr>', { desc = '[G]it [C]ommit' })
vim.keymap.set('n', '<leader>gf', '<cmd>diffget //2<cr>', { desc = 'Merge: take left (ours)' })
vim.keymap.set('n', '<leader>gj', '<cmd>diffget //3<cr>', { desc = 'Merge: take right (theirs)' })
