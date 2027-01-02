return {
	"akinsho/bufferline.nvim",
	version = "*",
	lazy = false,

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	opts = {
		highlights = {
			background = {
				fg = "#75818F",
			},

			buffer_visible = {
				fg = "#9CA8B7",
			},

			buffer_selected = {
				fg = "#C1CAD8",
				sp = "#6B8299",
				bold = false,
				italic = true,
			},

			indicator_selected = {
				fg = "#6B8299",
			},

			separator = {
				fg = "#35414D",
			},

			separator_visible = {
				fg = "#35414D",
			},

			separator_selected = {
				fg = "#35414D",
			},

			close_button = {
				fg = "#505C69",
			},

			close_button_visible = {
				fg = "#6B8299",
			},

			close_button_selected = {
				fg = "#8C98A6",
			},
		},
		options = {
			mode = "buffers",
			diagnostics = "nvim_lsp",
			separator_style = "thin",

			show_buffer_icons = true,
			show_buffer_close_icons = true,
			show_close_icon = false,
			always_show_bufferline = false,
			indicator = { style = "underline" },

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
