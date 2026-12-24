local toggle = "<F9>"

return {
	"akinsho/toggleterm.nvim",
	version = "*",
	cmd = "ToggleTerm",

	opts = {
		size = 12,
		open_mapping = toggle,
		direction = "horizontal",
		start_in_insert = true,
		persist_size = true,
		persist_mode = true,
		shade_terminals = false,
		close_on_exit = true,
	},

	keys = {
		-- Lazy replays the key after setup. ToggleTerm owns its terminal-local map.
		{ toggle, mode = { "n", "i" }, desc = "Toggle terminal" },
		{ "<leader>tt", "<cmd>ToggleTerm<CR>", desc = "Toggle terminal" },
	},
}
