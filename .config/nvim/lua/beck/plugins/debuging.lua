return {
	-- Mason pour installer les débogueurs
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
		},
		config = function()
			require("mason-nvim-dap").setup({
				ensure_installed = { "js" }, -- Installe js-debug-adapter automatiquement
				automatic_installation = true,
				handlers = {},
			})
		end,
	},
	-- Configuration DAP
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
			"nvim-neotest/nvim-nio",
			"leoluz/nvim-dap-go",
			"mfussenegger/nvim-dap-python",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			-- ══════════════════════════════════════════════
			-- Configuration UI
			-- ══════════════════════════════════════════════
			dapui.setup({
				icons = { expanded = "▾", collapsed = "▸", current_frame = "▸" },
				controls = {
					icons = {
						pause = "⏸",
						play = "▶",
						step_into = "⏎",
						step_over = "⏭",
						step_out = "⏮",
						step_back = "⏪",
						run_last = "▶▶",
						terminate = "⏹",
						disconnect = "⏏",
					},
				},
				layouts = {
					{
						elements = {
							{ id = "scopes", size = 0.33 },
							{ id = "breakpoints", size = 0.17 },
							{ id = "stacks", size = 0.25 },
							{ id = "watches", size = 0.25 },
						},
						size = 40,
						position = "left",
					},
					{
						elements = {
							{ id = "repl", size = 0.5 },
							{ id = "console", size = 0.5 },
						},
						size = 10,
						position = "bottom",
					},
				},
				floating = {
					max_height = 0.9,
					max_width = 0.5,
					border = "rounded",
					mappings = { close = { "q", "<Esc>" } },
				},
			})
			require("nvim-dap-virtual-text").setup({
				enabled = true,
				highlight_changed_variables = true,
				show_stop_reason = true,
			})
			-- Auto-ouverture/fermeture UI
			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end
			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end
			-- ══════════════════════════════════════════════
			-- Signes visuels
			-- ══════════════════════════════════════════════
			vim.fn.sign_define("DapBreakpoint", { text = "🔴", texthl = "Error" })
			vim.fn.sign_define("DapBreakpointCondition", { text = "🟡", texthl = "DiagnosticWarn" })
			vim.fn.sign_define("DapBreakpointRejected", { text = "❌", texthl = "DiagnosticError" })
			vim.fn.sign_define("DapStopped", { text = "▶️", texthl = "WarningMsg", linehl = "Visual" })
			vim.fn.sign_define("DapLogPoint", { text = "📝", texthl = "DiagnosticInfo" })
			-- ══════════════════════════════════════════════
			-- Configuration manuelle des adaptateurs JS
			-- CORRECTION: Utilisation de 'node' avec le chemin complet
			-- ══════════════════════════════════════════════
			dap.adapters["pwa-node"] = {
				type = "server",
				host = "localhost",
				port = "${port}",
				executable = {
					command = "node", -- ← CHANGÉ: node au lieu de js-debug-adapter
					args = {
						vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
						"${port}",
					},
				},
			}
			dap.adapters["pwa-chrome"] = {
				type = "server",
				host = "localhost",
				port = "${port}",
				executable = {
					command = "node", -- ← CHANGÉ: node au lieu de js-debug-adapter
					args = {
						vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
						"${port}",
					},
				},
			}
			-- ══════════════════════════════════════════════
			-- Configurations JavaScript/TypeScript
			-- ══════════════════════════════════════════════
			local js_languages = {
				"javascript",
				"typescript",
				"javascriptreact",
				"typescriptreact",
				"vue",
				"svelte",
			}
			for _, lang in ipairs(js_languages) do
				dap.configurations[lang] = {
					{
						type = "pwa-node",
						request = "launch",
						name = "Launch Node File",
						program = "${file}",
						cwd = "${workspaceFolder}",
						skipFiles = { "<node_internals>/**" },
						sourceMaps = true,
					},
					{
						type = "pwa-node",
						request = "launch",
						name = "Launch Node (ts-node)",
						runtimeExecutable = "ts-node",
						runtimeArgs = { "--transpile-only" },
						program = "${file}",
						cwd = "${workspaceFolder}",
						skipFiles = { "<node_internals>/**" },
						sourceMaps = true,
					},
					{
						type = "pwa-node",
						request = "attach",
						name = "Attach to Node Process",
						processId = require("dap.utils").pick_process,
						cwd = "${workspaceFolder}",
						skipFiles = { "<node_internals>/**" },
						sourceMaps = true,
					},
					{
						type = "pwa-chrome",
						request = "launch",
						name = "Launch Chrome",
						url = "http://localhost:3000",
						webRoot = "${workspaceFolder}",
						userDataDir = false,
						sourceMaps = true,
					},
				}
			end
			-- ══════════════════════════════════════════════
			-- Raccourcis clavier
			-- ══════════════════════════════════════════════
			local map = vim.keymap.set
			local opts = { silent = true, noremap = true }
			-- Session
			map("n", "<leader>dc", dap.continue, opts)
			map("n", "<leader>dr", dap.restart, opts)
			map("n", "<leader>dt", dap.terminate, opts)
			map("n", "<leader>dp", dap.pause, opts)
			-- Step
			map("n", "<leader>do", dap.step_over, opts)
			map("n", "<leader>di", dap.step_into, opts)
			map("n", "<leader>dO", dap.step_out, opts)
			map("n", "<leader>dj", dap.step_back, opts)
			-- Breakpoints
			map("n", "<leader>db", dap.toggle_breakpoint, opts)
			map("n", "<leader>dB", function()
				dap.set_breakpoint(vim.fn.input("Condition: "))
			end, opts)
			map("n", "<leader>dl", function()
				dap.set_breakpoint(nil, nil, vim.fn.input("Log message: "))
			end, opts)
			map("n", "<leader>dC", dap.clear_breakpoints, opts)
			-- UI
			map("n", "<leader>du", dapui.toggle, opts)
			map("n", "<leader>dR", dap.repl.toggle, opts)
			map({ "n", "v" }, "<leader>dh", function()
				require("dap.ui.widgets").hover()
			end, opts)
			map({ "n", "v" }, "<leader>de", function()
				dapui.eval()
			end, opts)
			-- Utilities
			map("n", "<leader>dL", dap.run_last, opts)
			map("n", "<leader>dS", function()
				require("dap.ui.widgets").centered_float(require("dap.ui.widgets").scopes)
			end, opts)
			map("n", "<leader>dF", function()
				require("dap.ui.widgets").centered_float(require("dap.ui.widgets").frames)
			end, opts)
		end,
	},
}
