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
		{
			"<leader>bd",
			"<cmd>bdelete<CR>",
			desc = "Close current buffer",
		},
		{
			"<leader>bo",
			"<cmd>BufferLineCloseOthers<CR>",
			desc = "Close other buffers",
		},
		{
			"<leader>bh",
			"<cmd>BufferLineCloseLeft<CR>",
			desc = "Close buffers to the left",
		},
		{
			"<leader>bl",
			"<cmd>BufferLineCloseRight<CR>",
			desc = "Close buffers to the right",
		},
	},
}
