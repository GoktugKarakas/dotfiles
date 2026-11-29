return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	init = function()
		vim.o.timeout = true
		vim.o.timeoutlen = 500
	end,
	opts = {
		spec = {

			{ "<leader>b", group = "Buffers" },
			{ "<leader>g", group = "Debugger" },
			{ "<leader>f", group = "Find" },
			{ "<leader>w", group = "Windows" },
			{ "<leader>t", group = "Terminal" },
			{ "<leader>x", group = "Trouble" },
			{ "<leader>h", group = "Git Hunks" },
			{ "<leader>c", group = "Code" },
			{ "<leader>r", group = "Refactoring" },
			{ "<leader>m", group = "Formatting" },
			{ "<leader>l", group = "Lint / LazyGit" },
		},
	},
}
