return {
	"neovim/nvim-lspconfig",
	lazy = false,
	dependencies = {
		"hrsh7th/cmp-nvim-lsp",
		{ "antosha417/nvim-lsp-file-operations", config = true },
		{ "folke/lazydev.nvim", ft = "lua", opts = {} },
	},
	config = function()
		local cmp_nvim_lsp = require("cmp_nvim_lsp")
		local keymap = vim.keymap

		-- LSP keybindings
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {
				clear = true,
			}),
			callback = function(ev)
				local client = vim.lsp.get_client_by_id(ev.data.client_id)
				if client and client.name == "copilot" then
					vim.lsp.inline_completion.enable(true, { bufnr = ev.buf, client_id = client.id })
					vim.keymap.set("i", "<M-a>", function()
						-- Give the conventional completion menu priority.
						local cmp = package.loaded["cmp"]
						if not (cmp and cmp.visible()) then
							vim.lsp.inline_completion.get()
						end
					end, { buffer = ev.buf, silent = true, desc = "Accept Copilot suggestion" })
					return
				end

				local map = function(mode, lhs, rhs, desc)
					keymap.set(mode, lhs, rhs, {
						buffer = ev.buf,
						silent = true,
						desc = desc,
					})
				end

				map("n", "gR", "<cmd>Telescope lsp_references<CR>", "Show LSP references")
				map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
				map("n", "gd", "<cmd>Telescope lsp_definitions<CR>", "Show LSP definitions")
				map("n", "gi", "<cmd>Telescope lsp_implementations<CR>", "Show LSP implementations")
				map("n", "gt", "<cmd>Telescope lsp_type_definitions<CR>", "Show LSP type definitions")
				map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "See available code actions")
				map("n", "<leader>rn", vim.lsp.buf.rename, "Smart rename")
				map("n", "<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", "Show buffer diagnostics")
				map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")

				map("n", "[d", function()
					vim.diagnostic.jump({ count = -1, float = true })
				end, "Go to previous diagnostic")

				map("n", "]d", function()
					vim.diagnostic.jump({ count = 1, float = true })
				end, "Go to next diagnostic")

				map("n", "K", vim.lsp.buf.hover, "Show documentation under cursor")
				map("n", "<leader>rs", "<cmd>lsp restart<CR>", "Restart LSP")
			end,
		})

		-- Diagnostic signs
		vim.diagnostic.config({
			signs = {
				text = {
					[vim.diagnostic.severity.ERROR] = " ",
					[vim.diagnostic.severity.WARN] = " ",
					[vim.diagnostic.severity.HINT] = " ",
					[vim.diagnostic.severity.INFO] = " ",
				},
			},
		})

		-- Default configuration for all language servers
		vim.lsp.config("*", {
			capabilities = cmp_nvim_lsp.default_capabilities(),
		})

		-- Lua-specific configuration
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
					completion = {
						callSnippet = "Replace",
					},
				},
			},
		})
	end,
}
