return {
	"Vigemus/iron.nvim",
	config = function()
		local iron = require("iron.core")

		iron.setup({
			config = {
				scratch_repl = true,
				repl_definition = {
					javascript = {
						command = { "node" },
					},
				},
				repl_open_cmd = require("iron.view").split.vertical.botright(50),
			},
			keymaps = {
				send_motion = "<leader>rc",
				visual_send = "<leader>rc",
				send_line = "<leader>rl", -- Changé de sl à rl
				send_file = "<leader>rf",
				cr = "<leader>r<cr>",
			},
		})
	end,
	keys = {
		{ "<leader>ro", "<cmd>IronRepl<cr>", desc = "󱊈 Open REPL" },
		-- Changé de rs à ro
		{ "<leader>rr", "<cmd>IronRestart<cr>", desc = "󰜉 Restart REPL" },
		{ "<leader>rt", "<cmd>IronFocus<cr>", desc = "󰈈 Focus REPL" },
		-- Changé de rf à rt
		{ "<leader>rh", "<cmd>IronHide<cr>", desc = "󰈈 Hide REPL" },
	},
}
