---@type lz.n.PluginSpec
return {
	"catppuccin-nvim",
	lazy = false,
	priority = 1200,
	after = function()
		require("catppuccin").setup({
			term_colors = true,
			transparent_background = true,
			float = {
				transparent = true,
			},
			styles = {
				comments = { "italic" },
				conditionals = { "italic" },
			},
			integrations = {
				telescope = {
					enabled = true,
				},
			},
		})
		vim.cmd.colorscheme("catppuccin-nvim")
	end,
}
