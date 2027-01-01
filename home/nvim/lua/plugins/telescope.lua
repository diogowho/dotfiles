---@type lz.n.PluginSpec
return {
	"telescope",
	event = "DeferredUIEnter",
	after = function()
		require("telescope").setup({
			defaults = {
				initial_mode = "insert",
				selection_strategy = "reset",
				sorting_strategy = "ascending",
				layout_strategy = "horizontal",
				layout_config = {
					horizontal = {
						prompt_position = "top",
						preview_width = 0.55,
						results_width = 0.8,
					},
					vertical = {
						mirror = false,
					},
					width = 0.87,
					height = 0.80,
					preview_cutoff = 120,
				},
			},
			pickers = {
				find_files = {
					hidden = true,
				},
			},
			extensions = {
				fzf = {
					fuzzy = true,
					override_generic_sorter = true,
					override_file_sorter = true,
					case_mode = "smart_case",
				},
			},
		})

		require("telescope").load_extension("fzf")
		require("telescope").load_extension("file_browser")

		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { silent = true, desc = desc })
		end

		local builtin = require("telescope.builtin")

		map("<leader>ff", "<cmd>lua require('telescope.builtin').find_files()<cr>", "find files")
		map("<leader>fb", "<cmd>Telescope file_browser<cr>", "browse files")
		map("<leader>fg", "<cmd>lua require('telescope.builtin').live_grep()<cr>", "grep through all files")
		map(
			"<leader>fl",
			"<cmd>lua require('telescope.builtin').current_buffer_fuzzy_find()<cr>",
			"find in this buffer"
		)
		map("<leader>fi", "<cmd>Telescope lsp_implementations<cr>", "find implementation")
		map("<leader>fr", "<cmd>lua require('telescope.builtin').lsp_references()<cr>", "find references")
		map("<leader>fd", "<cmd>lua require('telescope.builtin').lsp_definitions()<cr>", "find definitions")
		map("<leader>ft", "<cmd>lua require('telescope.builtin').lsp_type_definitions()<cr>", "find type definitions")
	end,
}
