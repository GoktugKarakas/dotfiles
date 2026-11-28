return {
	"akinsho/toggleterm.nvim",
	version = "*",

	opts = {
		size = 12,
		open_mapping = [[<C-`>]],
		direction = "horizontal",
		start_in_insert = true,
		persist_size = true,
		persist_mode = true,
		shade_terminals = false,
		close_on_exit = true,
	},

	keys = {
		{
			"<leader>tt",
			"<cmd>ToggleTerm<CR>",
			desc = "Toggle terminal",
		},
	},
}
