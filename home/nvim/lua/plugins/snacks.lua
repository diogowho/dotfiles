---@type lz.n.PluginSpec
return {
	"snacks.nvim",
	priority = 1000,
	after = function()
		local snacks = require("snacks")

		---@type snacks.Config
		local opts = {
			bigfile = { enabled = true },
			quickfile = { enabled = true },
			input = { enabled = true },
			words = { enabled = true },
			indent = {
				enabled = true,
				scope = { enabled = false },
			},
		}

		snacks.setup(opts)

		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
		end

		map("n", "<C-N>", snacks.explorer.open, "open file explorer")
	end,
}
