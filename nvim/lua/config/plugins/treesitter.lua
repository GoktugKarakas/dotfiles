return {
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		config = function()
			local ts = require("nvim-treesitter")

			ts.setup({})

			-- Core Neovim and configuration
			ts.install({
				"lua",
				"vim",
				"vimdoc",
				"query",

				-- Systems and compiled languages
				"c",
				"cpp",
				"c_sharp",
				"java",

				-- Web development
				"javascript",
				"typescript",
				"tsx",
				"html",
				"css",

				-- Scripting and databases
				"python",
				"sql",
				"bash",

				-- Documentation and configuration
				"markdown",
				"markdown_inline",
				"json",
				"yaml",
				"cmake",
				"gitignore",
				"dockerfile",
			})

			-- Native Treesitter highlighting and indentation
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),

				callback = function(args)
					local ok = pcall(vim.treesitter.start, args.buf)

					if not ok then
						return
					end

					local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)

					if lang and vim.treesitter.query.get(lang, "indents") then
						vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
					end
				end,
			})
		end,
	},
}
