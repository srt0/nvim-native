vim.pack.add({
  'https://github.com/nvim-mini/mini.pick',
})

require('mini.pick').setup()

vim.keymap.set('n', '<leader>f', '<cmd>Pick files<cr>')
vim.keymap.set('n', '<leader>/', '<cmd>Pick grep_live<cr>')

