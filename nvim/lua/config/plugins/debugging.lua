return {
	"mfussenegger/nvim-dap",

	dependencies = {
		"rcarriga/nvim-dap-ui",
		"nvim-neotest/nvim-nio",
	},

	config = function()
		local dap = require("dap")
		local dapui = require("dapui")
		local keymap = vim.keymap

		-- Debug adapter
		dap.adapters.codelldb = {
			type = "server",
			port = "${port}",
			executable = {
				command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
				args = { "--port", "${port}" },
			},
		}

		-- C/C++ launch configuration
		dap.configurations.cpp = {
			{
				name = "Launch executable",
				type = "codelldb",
				request = "launch",

				program = function()
					return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
				end,

				cwd = "${workspaceFolder}",
				stopOnEntry = false,
				args = {},
			},
		}

		dap.configurations.c = dap.configurations.cpp

		-- Debugger interface
		dapui.setup({})

		-- Automatically open and close debugger UI
		dap.listeners.before.attach.dapui_config = function()
			dapui.open()
		end

		dap.listeners.before.launch.dapui_config = function()
			dapui.open()
		end

		dap.listeners.before.event_terminated.dapui_config = function()
			dapui.close()
		end

		dap.listeners.before.event_exited.dapui_config = function()
			dapui.close()
		end

		-- Debugging keybindings
		keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Start/Continue" })

		keymap.set("n", "<F10>", dap.step_over, { desc = "Debug: Step Over" })

		keymap.set("n", "<F11>", dap.step_into, { desc = "Debug: Step Into" })

		keymap.set("n", "<F12>", dap.step_out, { desc = "Debug: Step Out" })

		-- Debugging keybindings
		keymap.set("n", "<leader>bb", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })

		keymap.set("n", "<leader>bB", function()
			dap.set_breakpoint(vim.fn.input("Condition: "))
		end, { desc = "Debug: Conditional Breakpoint" })

		keymap.set("n", "<leader>bc", dap.continue, { desc = "Debug: Continue" })

		keymap.set("n", "<leader>br", dap.restart, { desc = "Debug: Restart" })

		keymap.set("n", "<leader>bt", dap.terminate, { desc = "Debug: Terminate" })

		keymap.set("n", "<leader>bu", dapui.toggle, { desc = "Debug: Toggle UI" })

		keymap.set("n", "<leader>be", dapui.eval, { desc = "Debug: Evaluate Expression" })

		-- Breakpoint indicators
		vim.fn.sign_define("DapBreakpoint", {
			text = "●",
			texthl = "DiagnosticError",
		})

		vim.fn.sign_define("DapStopped", {
			text = "▶",
			texthl = "DiagnosticWarn",
			linehl = "Visual",
		})

		vim.fn.sign_define("DapBreakpointRejected", {
			text = "○",
			texthl = "DiagnosticError",
		})
	end,
}
