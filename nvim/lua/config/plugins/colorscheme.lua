return {
	"navarasu/onedark.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		style = "darker",
		transparent = false,
		diagnostics = { darker = false },
		highlights = {
			NormalNC = { bg = "$bg_d", fg = "$fg" },
			WinSeparator = { fg = "$grey" },
			FloatBorder = { fg = "$light_grey", bg = "$bg1" },
			Visual = { bg = "$diff_text" },
		},
	},
	config = function(_, opts)
		require("onedark").setup(opts)
		vim.cmd.colorscheme("onedark")
	end,
}
