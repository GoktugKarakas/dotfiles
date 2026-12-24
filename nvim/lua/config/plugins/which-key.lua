return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	init = function()
		vim.o.timeout = true
		vim.o.timeoutlen = 500
	end,
	opts = {
		delay = 250,
		defer = function(ctx)
			return ctx.mode == "v" or ctx.mode == "V" or ctx.mode == "<C-V>"
		end,
		win = { border = "rounded", padding = { 0, 2 } },
		layout = { spacing = 3, width = { min = 22 } },
		icons = { mappings = false, group = "", separator = "→" },
		show_help = false,
		spec = {
			{ "<leader>b", group = "󰓩  Buffers" },
			{ "<leader>c", mode = { "n", "x" }, group = "  Code" },
			{ "<leader>d", group = "  Debugging" },
			{ "<leader>f", group = "  Find" },
			{ "<leader>g", group = "  Git" },
			{ "<leader>h", mode = { "n", "x" }, group = "󰊢  Git hunks" },
			{ "<leader>t", group = "  Terminal" },
			{ "<leader>w", group = "  Windows" },
			{ "<leader>x", group = "  Diagnostics and Trouble" },
		},
	},
}
