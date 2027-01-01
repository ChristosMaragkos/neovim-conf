return {
	"tpope/vim-abolish",
	{ "godlygeek/tabular", cmd = "Tabularize" },
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").install({ "make", "bash" })

			vim.api.nvim_create_autocmd("FileType", {
				pattern = "make",
				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	},

	-- Only color the keyword (e.g. NOTE) and not the colon in todo comments
	{
		"folke/todo-comments.nvim",
		opts = {
			keywords = {
				WIP = { icon = "󰔟", color = "wip" },
			},
			colors = {
				wip = { "#F59E0B", "WarningMsg" },
			},
			highlight = {
				before = "",
				keyword = "fg",
				after = "fg",
			},
		},
	},
}
