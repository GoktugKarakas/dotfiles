return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = function()
		local lazy_status = require("lazy.status")

		return {
			options = {
				theme = "onedark",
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
					{ "fileformat", cond = function() return vim.bo.fileformat ~= "unix" end },
					{ "filetype", colored = false },
				},
			},
		}
	end,
}
