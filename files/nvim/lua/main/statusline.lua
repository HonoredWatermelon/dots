-- Getting transparency
local col = { fg = '#cdd6f4', bg = 'none' }
local tm = {}

for _, m in ipairs({
	'normal',
	'insert',
	'visual',
	'replace',
	'command',
	'terminal',
}) do tm[m] = {
	a = col, b = col, c = col,
	x = col, y = col, z = col
} end
-- This too
tm.inactive = {
	a = col, b = col, c = col
}

require('lualine').setup {
	options = {
		icons_enabled = false,
		theme = tm,
		component_separators = { left = '', right = ''},
		section_separators = { left = '', right = ''},
		always_divide_middle = true,
		always_show_tabline = true,
		globalstatus = false,
	},
	sections = {
		lualine_a = {'mode'},
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {'filename'},
		lualine_z = {'location'}
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {},
		lualine_z = {}
	},
}
-- Setting it up
vim.api.nvim_set_hl(0, 'StatusLine', {bg = 'none'})
vim.api.nvim_set_hl(0, 'StatusLineNc', {bg = 'none'})
