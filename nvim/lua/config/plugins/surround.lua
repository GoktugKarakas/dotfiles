return {
	"kylechui/nvim-surround",
	event = { "BufReadPre", "BufNewFile" },
	version = "*",
	init = function()
		vim.g.nvim_surround_no_visual_mappings = true
	end,
	keys = {
		{ "<leader>cw", "<Plug>(nvim-surround-visual)", mode = "x", desc = "Wrap selection" },
		{ "gS", "<Plug>(nvim-surround-visual-line)", mode = "x", desc = "Wrap selection on new lines" },
	},
	config = true,
}
