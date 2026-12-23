vim.lsp.config("*", {
	root_markers = { ".git" },
	capabilities = {
		textDocument = {
			semanticTokens = {
				multilineTokenSupport = true,
			},
		},
	},
})

local servers = {
	-- keep-sorted start block=yes
	astro = {},
	emmet_language_server = {
		filetypes = {
			"vue",
			"astro",
			"css",
			"html",
		},
	},
	jsonls = {
		before_init = function(_, config)
			config.settings.json.schemas = require("schemastore").json.schemas()
		end,
		settings = {
			json = {
				validate = { enable = true },
			},
		},
	},
	just = {},
	lua_ls = {
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
				hint = {
					enable = true,
					arrayIndex = "Disable",
				},
			},
		},
	},
	nil_ls = {
		settings = {
			["nil"] = {
				formatting = {
					command = { "nixfmt" },
				},
				diagnostics = {
					bindingEndHintMinLines = 2,
				},
			},
		},
	},
	nixd = {},
	rust_analyzer = {},
	tailwindcss = {
		filetypes = {
			"vue",
			"astro",
			"javascriptreact",
			"typescriptreact",
			"html",
			"css",
		},
	},
	tsc = {},
	yamlls = {
		before_init = function(_, config)
			config.settings.yaml.schemas =
				vim.tbl_extend("keep", config.settings.yaml.schemas, require("schemastore").yaml.schemas())
		end,
		settings = {
			yaml = {
				completion = true,
				validate = true,
				suggest = {
					parentSkeletonSelectedFirst = true,
				},
				schemas = {
					["https://json.schemastore.org/github-workflow"] = ".github/workflows/*",
					["https://json.schemastore.org/helmfile"] = "helmfile.{yaml,yml}",
					["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "docker-compose.{yml,yaml}",
				},
			},
			redhat = {
				telemetry = {
					enable = false,
				},
			},
		},
	},
	-- keep-sorted end
}
for server, config in pairs(servers) do
	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	float = {
		focusable = false,
		style = "minimal",
		border = "rounded",
		source = "if_many",
		header = "",
		prefix = "",
	},
})

vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { noremap = true, silent = true, desc = "LSP Hover Documentation" })
