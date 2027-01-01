---@type lz.n.PluginSpec[]
return {
	{
		"blink.cmp",
		event = "DeferredUIEnter",
		after = function()
			---@type blink.cmp.Config
			local opts = {
				keymap = {
					["<c-space>"] = { "show", "show_documentation", "hide_documentation", "fallback" },
					["<C-e>"] = { "hide" },
					["<tab>"] = {
						"select_and_accept",
						"snippet_forward",
						"fallback",
					},
					["<s-tab>"] = { "snippet_backward", "fallback" },
					["<down>"] = { "select_next", "fallback" },
					["<up>"] = { "select_prev", "fallback" },
					["<c-j>"] = { "scroll_documentation_down", "fallback" },
					["<c-k>"] = { "scroll_documentation_up", "fallback" },
				},

				completion = {
					list = {
						cycle = {
							from_top = false,
							from_bottom = false,
						},
					},

					menu = {
						scrolloff = 0,
						border = "none",
						draw = {
							treesitter = { "buffer", "lsp" },
							columns = { { "kind_icon" }, { "label", "label_description", gap = 1 }, { "source_name" } },
							components = {
								source_name = {
									width = { max = 30 },
									text = function(ctx)
										return string.format("(%s)", ctx.source_name)
									end,
									highlight = "BlinkCmpSource",
								},
							},
						},
					},

					ghost_text = {
						enabled = true,
					},
				},

				sources = {
					transform_items = function(_, items)
						return vim.iter(ipairs(items))
							:map(function(_, item)
								if item.kind == require("blink.cmp.types").CompletionItemKind.Snippet then
									item.score_offset = item.score_offset + 1
								end
								return item
							end)
							:totable()
					end,
					min_keyword_length = function()
						return vim.bo.filetype == "markdown" and 2 or 1
					end,
				},

				signature = {
					enabled = true,
				},

				fuzzy = {
					max_typos = 0,
					prebuilt_binaries = {
						download = false,
					},
				},
			}

			require("blink.cmp").setup(opts)
		end,
	},

	{ "SchemaStore.nvim" },
}
