---@type lz.n.PluginSpec[]
return {
	{
		"mini.surround",
		event = "InsertEnter",
		after = function()
			require("mini.surround").setup({
				mappings = {
					add = "S",
					delete = "ds",
					replace = "cs",
					update_n_lines = "",
					suffix_last = "",
					suffix_next = "",
				},
			})
		end,
	},

	{
		"mini.pairs",
		event = "InsertEnter",
		after = function()
			require("mini.pairs").setup()
		end,
	},
}
