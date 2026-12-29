-- GitHub Copilot (inline suggestions) and Claude Code
vim.pack.add {
  'https://github.com/github/copilot.vim',
  -- Community plugin by Coder: Anthropic has no official Neovim plugin.
  -- Pinned to tagged releases, since it is still in beta.
  { src = 'https://github.com/coder/claudecode.nvim', version = vim.version.range '*' },
}

require('claudecode').setup {
  terminal = { provider = 'native' }, -- no need for snacks.nvim
}

local map = vim.keymap.set
map('n', '<leader>ac', '<cmd>ClaudeCode<cr>', { desc = 'Claude: toggle' })
map('n', '<leader>af', '<cmd>ClaudeCodeFocus<cr>', { desc = 'Claude: focus' })
map('n', '<leader>ar', '<cmd>ClaudeCode --resume<cr>', { desc = 'Claude: resume' })
map('n', '<leader>aC', '<cmd>ClaudeCode --continue<cr>', { desc = 'Claude: continue' })
map('n', '<leader>am', '<cmd>ClaudeCodeSelectModel<cr>', { desc = 'Claude: select model' })
map('n', '<leader>ab', '<cmd>ClaudeCodeAdd %<cr>', { desc = 'Claude: add current buffer' })
map('v', '<leader>as', '<cmd>ClaudeCodeSend<cr>', { desc = 'Claude: send selection' })
map('n', '<leader>aa', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = 'Claude: accept diff' })
map('n', '<leader>ad', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = 'Claude: deny diff' })
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'NvimTree',
  callback = function(ev) map('n', '<leader>as', '<cmd>ClaudeCodeTreeAdd<cr>', { buffer = ev.buf, desc = 'Claude: add file' }) end,
})
