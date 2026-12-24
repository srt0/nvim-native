vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set('n', '<leader>w', ':w!<CR>')

vim.keymap.set('n', '<ESC>', ':nohlsearch<CR>', { desc = 'Clear Search Highlights' })

-- center screen when jumping
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search result (centered)' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search result (centered)' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Half page down (centered)' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Half page up (centered)' })

vim.keymap.set('i', 'jj', '<ESC>')
vim.keymap.set({ 'n', 'v' }, ';', ':')
vim.keymap.set('n', 'B', '^')
vim.keymap.set('n', 'E', '$')

-- Buffer navigation
vim.keymap.set('n', '<leader>bn', ':bnext<CR>', { desc = 'Next Buffer' })
vim.keymap.set('n', '<leader>bp', ':bprevious<CR>', { desc = 'Previous Buffer' })

-- split navigation
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- tab navigation
vim.keymap.set('n', '<leader>tt', '<cmd>tabnew<CR>', { desc = 'Create new tab' })
vim.keymap.set('n', '<leader>tp', '<cmd>tabp<CR>', { desc = 'Previous tab' })  
vim.keymap.set('n', '<leader>tn', '<cmd>tabn<CR>', { desc = 'Next tab' })

-- Splitting
vim.keymap.set('n', '<leader>sv', ':vsplit<CR>', { desc  = 'Split window vertically' })
vim.keymap.set('n', '<leader>sh', ':split<CR>', { desc  = 'Split window horizontally' })

-- Move line up / down
vim.keymap.set('n', '<A-j>', ':m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', ':m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Better indenting in visual mode
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left and reselect' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right and resect' })

-- Quick file navigation
-- vim.keymap.set('n', '<leader>ff', ':find ', { desc = 'Find file'})

-- Resize window using <ctrl> arrow keys
-- vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Increase Window Height" })
-- vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Decrease Window Height" })
-- vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Decrease Window Width" })
-- vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Increase Window Width" })

-- Oil
-- vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Start Oil Plugin" })

vim.keymap.set(
  'n',
  'p',
  function()
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    vim.cmd('put')
    vim.api.nvim_win_set_cursor(0, { row + 1, col })
  end
)

