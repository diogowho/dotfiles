---@type lz.n.PluginSpec
return {
	"conform.nvim",
	event = "DeferredUIEnter",
	after = function()
		---@type conform.setupOpts
		local opts = {
			formatters_by_ft = {
				-- keep-sorted start
				astro = { "prettierd", "prettier" },
				html = { "prettierd", "prettier" },
				javascript = { "prettierd", "prettier" },
				json = { "prettierd", "prettier" },
				lua = { "stylua" },
				nix = { "nixfmt" },
				sh = { "shfmt" },
				terraform = { "tofu_fmt" },
				typescript = { "prettierd", "prettier" },
				typescriptreact = { "prettierd", "prettier" },
				-- keep-sorted end
			},
			format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
		}

		require("conform").setup(opts)
	end,
}
