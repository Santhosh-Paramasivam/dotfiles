o = vim.o
o.number = true
o.relativenumber = true
o.clipboard = "unnamedplus"
o.termguicolors = true
o.expandtab = true
o.tabstop = 4
o.shiftwidth = 4
o.smartindent = true
o.conceallevel = 2

require("config.lazy")
vim.cmd[[colorscheme catppuccin]]
-- require("bufferline").setup({})
require("colorizer").setup()

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>n', ':Neotree filesystem reveal left toggle<CR>')

vim.keymap.set('n', '<leader>ot', ':ObsidianToday<CR>')
vim.keymap.set('n', '<leader>oy', ':ObsidianYesterday<CR>')
vim.keymap.set('n', '<leader>om', ':ObsidianTomorrow<CR>')
vim.keymap.set('n', '<leader>on', ':ObsidianNew<CR>')

vim.keymap.set('n', '<leader>bd', ':bdelete<CR>')

vim.keymap.set('n', '<leader>tn', ':tabnew<CR>')
vim.keymap.set('n', '<leader>td', ':tabclose')
vim.keymap.set('n', '<leader>tt', ':tabnew<CR>:term<CR>')
vim.keymap.set('t', '<C-N>', '<C-\\><C-n>')


require('nvim-treesitter').install {'lua', 'markdown', 'markdown_inline'}
