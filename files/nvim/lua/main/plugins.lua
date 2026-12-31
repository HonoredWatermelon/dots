return {
	-- Theme
	{
		'catppuccin/nvim',
		config = function()
			vim.api.nvim_set_hl(0, 'Normal', {bg = 'none'})
			vim.cmd[[colorscheme catppuccin-mocha]]
		end
	},
	-- Statusline
	{
		'nvim-lualine/lualine.nvim'
	},
	-- Grep
	{
		'nvim-telescope/telescope.nvim',
		dependencies = {'nvim-lua/plenary.nvim'}
	},
	-- Oil
	{
		'stevearc/oil.nvim', opts = {}
	},
	-- Autoclosing
	{
		'windwp/nvim-autopairs',
		event = "InsertEnter",
		config = true
	},
	-- Anims
	{
		'josstei/whisk.nvim',
		init = function()
			vim.g.whisk_auto_setup = 0
		end,
		opts = {}
	},
	-- Comments
	{
		'nvim-mini/mini.comment',
		version = false
	},
	-- Treesitter
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false, build = ':TSUpdate',
		-- Start
		config = function()
			vim.api.nvim_create_autocmd('Filetype',{
				pattern = { '<filetype>' },
				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	}
}
