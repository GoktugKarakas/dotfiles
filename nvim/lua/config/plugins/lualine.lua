return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },

	opts = function()
		local lazy_status = require("lazy.status")
		local theme = vim.deepcopy(require("lualine.themes.onedark"))

		-- Mode indicators
		theme.normal.a = { fg = "#A8C1D6", bg = "#344958" }
		theme.insert.a = { fg = "#9DBBA6", bg = "#34483F" }
		theme.visual.a = { fg = "#BBA7CB", bg = "#453B50" }
		theme.replace.a = { fg = "#CCA0A0", bg = "#50383B" }

		theme.command = theme.command or {}
		theme.command.a = { fg = "#D0BF96", bg = "#504735" }

		return {
			options = {
				theme = theme,
				section_separators = "",
				component_separators = "",
				disabled_filetypes = { statusline = { "alpha" } },
			},

			sections = {
				lualine_x = {
					{ lazy_status.updates, cond = lazy_status.has_updates },
					{
						"encoding",
						cond = function()
							return vim.bo.fileencoding ~= "" and vim.bo.fileencoding ~= "utf-8"
						end,
					},
					{
						"fileformat",
						cond = function()
							return vim.bo.fileformat ~= "unix"
						end,
					},
					{ "filetype", colored = false },
				},
			},
		}
	end,
}
