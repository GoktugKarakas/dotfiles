return {
	"navarasu/onedark.nvim",
	lazy = false,
	priority = 1000,
	opts = {
		style = "darker",
		-- transparent = false, to have normal bg uncomment this and the NormalNC
		transparent = true,
		diagnostics = { darker = false },
		highlights = {
			-- NormalNC = { bg = "$bg_d", fg = "$fg" },
			NormalNC = { bg = "NONE", fg = "$fg" },
			WinSeparator = { fg = "#35414D" },
			FloatBorder = { fg = "$light_grey", bg = "$bg1" },
			Visual = { bg = "$diff_text" },

			-- Line numbers
			LineNr = { fg = "#505C69" },
			CursorLineNr = { fg = "#6B8299", fmt = "bold" },

			-- File explorer
			NvimTreeIndentMarker = { fg = "#303D49" },
			NvimTreeWinSeparator = { fg = "#35414D" },

			-- Indentation
			IblIndent = { fg = "#303840" },
			IblScope = { fg = "#66516E" },

			-- Variables and parameters
			Identifier = { fg = "#C1CAD8" },
			["@variable"] = { fg = "#C1CAD8" },
			["@variable.parameter"] = { fg = "#C1CAD8" },
			["@lsp.type.variable"] = { fg = "#C1CAD8" },
			["@lsp.type.parameter"] = { fg = "#C1CAD8" },

			-- Types
			Type = { fg = "#E2B86B" },
			["@type"] = { fg = "#E2B86B" },
			["@type.builtin"] = { fg = "#E2B86B" },
			["@lsp.type.builtinType"] = { fg = "#E2B86B" },

			-- Functions
			Function = { fg = "#6CAEF5" },
			["@function"] = { fg = "#6CAEF5" },
			["@function.call"] = { fg = "#6CAEF5" },
			["@lsp.type.function"] = { fg = "#6CAEF5" },

			-- Members and properties
			["@property"] = { fg = "#70B9BD" },
			["@variable.member"] = { fg = "#70B9BD" },
			["@lsp.type.property"] = { fg = "#70B9BD" },

			-- Comments
			Comment = { fg = "#729C92", fmt = "italic" },
			["@comment"] = { fg = "#729C92", fmt = "italic" },
			["@comment.documentation"] = { fg = "#729C92", fmt = "italic" },
			["@lsp.type.comment"] = { fg = "#729C92", fmt = "italic" },
		},
	},
	config = function(_, opts)
		require("onedark").setup(opts)
		vim.cmd.colorscheme("onedark")
	end,
}
