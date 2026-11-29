return {
	"akinsho/bufferline.nvim",
	version = "*",
	lazy = false,

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		options = {
			mode = "buffers",
			diagnostics = "nvim_lsp",
			separator_style = "thin",

			show_buffer_icons = true,
			show_buffer_close_icons = true,
			show_close_icon = false,
			always_show_bufferline = true,

			offsets = {
				{
					filetype = "NvimTree",
					text = "File Explorer",
					text_align = "center",
					separator = true,
				},
			},
		},
	},

	keys = {
		{
			"<S-l>",
			"<cmd>BufferLineCycleNext<CR>",
			desc = "Next buffer",
		},
		{
			"<S-h>",
			"<cmd>BufferLineCyclePrev<CR>",
			desc = "Previous buffer",
		},
		{
			"<leader>bp",
			"<cmd>BufferLinePick<CR>",
			desc = "Pick buffer",
		},
		{
			"<leader>bx",
			"<cmd>BufferLinePickClose<CR>",
			desc = "Pick buffer to close",
		},
	},
}
