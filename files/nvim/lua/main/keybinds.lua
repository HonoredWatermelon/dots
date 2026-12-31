-- Shortcut
local mp = vim.keymap.set

-- Telescope
local builtin = require('telescope.builtin')
mp('n', '<leader>fg', builtin.grep_string)
mp('n', '<leader>ff', builtin.find_files)
mp('n', '<leader>fl', builtin.live_grep)
mp('n', '<leader>fb', builtin.buffers)

-- Oil
mp('n', '<leader>ocd', '<CMD>Oil<CR>')

-- Misc
mp('n', '<leader>cl', '<CMD>nohlsearch<CR>')
mp('n', '<leader>cd', '<CMD>Ex<CR>')
