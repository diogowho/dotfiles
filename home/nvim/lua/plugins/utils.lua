---@type lz.n.PluginSpec
return {
	"cloak.nvim",
	event = "BufAdd",
	after = function()
		require("cloak").setup({
			patterns = {
				{
					file_pattern = {
						".env",
						".env.local",
						".env.production",
						".env.development",
						"*.age",
					},
					cloak_pattern = { ":.+", "=.+" },
				},
			},
		})
	end,
}
