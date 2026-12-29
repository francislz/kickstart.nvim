-- Notifications and file tree
vim.pack.add {
  'https://github.com/rcarriga/nvim-notify',
  'https://github.com/nvim-tree/nvim-tree.lua',
}

vim.notify = require 'notify'

require('nvim-tree').setup {
  disable_netrw = true,
  hijack_netrw = true,
  sync_root_with_cwd = true,
  view = { width = 30, side = 'left', signcolumn = 'yes' },
}
vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<cr>', { desc = 'File [E]xplorer' })
