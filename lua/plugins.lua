return {
	{
		"Mofiqul/dracula.nvim",
		lazy = false,
		priority = 1000,
		opts = {
			transparent_bg = true, -- or false if you want a solid background
			italic_comment = true,
		},
	},
	{
		"nvim-lualine/lualine.nvim",
		opts = {
			options = {
				theme = "dracula-nvim",
				component_separators = "|",
				section_separators = "",
			},
		},
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
		},
		keys = {
			{
				"<leader>?",
				function()
					require("which-key").show({ global = false })
				end,
				desc = "Buffer Local Keymaps (which-key)",
			},
		},
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		cmd = "Telescope",
		opts = {},
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			highlight = { enable = true },
			indent = { enable = true },
			ensure_installed = {
				"lua",
				"python",
				"javascript",
				"typescript",
				"tsx",
				"json",
				"yaml",
				"toml",
				"bash",
				"html",
				"css",
				"markdown",
				"markdown_inline",
			},
		},
		config = function(_, opts)
			require("nvim-treesitter.configs").setup(opts)
		end,
	},
	{
		"numToStr/Comment.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = { fast_wrap = {} },
	},
	{
		"nvimtools/none-ls.nvim",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local null = require("null-ls")
			null.setup({
				sources = {
					-- Add more as you like (ensure tools are installed on your system)
					null.builtins.formatting.prettier,
					null.builtins.formatting.stylua,
					null.builtins.formatting.black,
					-- null.builtins.diagnostics.eslint_d,
				},
			})
		end,
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- your configuration comes here
			-- or leave it empty to use the default settings
			-- refer to the configuration section below
			image = { enabled = true },
			bigfile = { enabled = true },
			-- dashboard = { enabled = true },
			-- explorer = { enabled = true },
			-- indent = { enabled = true },
			input = { enabled = true, border = "rounded" },
			picker = {
				enabled = true,
				ui_select = true,
				layouts = {
					select = {
						layout = {
							relative = "cursor",
							width = 70,
							min_width = 0,
							row = 1,
						},
					},
				},
			},
			-- notifier = { enabled = true },
			-- quickfile = { enabled = true },
			-- scope = { enabled = true },
			-- scroll = { enabled = true },
			-- statuscolumn = { enabled = true },
			-- words = { enabled = true },
		},
		-- config = function()
		-- 	local ok_snacks, snacks = pcall(require, "snacks")
		-- 	if ok_snacks and snacks.picker and snacks.picker.select then
		-- 		vim.ui.select = snacks.picker.select
		-- 	end
		-- end,
	},
}
