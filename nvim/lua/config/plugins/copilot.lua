return {
	"zbirenbaum/copilot.lua",
	event = "InsertEnter",
	cmd = "Copilot",
	opts = {
		suggestion = {
			enabled = true,
			auto_trigger = false,
			trigger_on_accept = false,
			hide_during_completion = true,
			keymap = {
				next = "<M-s>",
				accept = "<M-a>",
				dismiss = "<M-d>",
			},
		},
		panel = {
			enabled = false,
		},
	},
}
