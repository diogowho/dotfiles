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

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
	callback = function(ev)
		vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })

		local opts = { buffer = ev.buf }

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "<C-k>", vim.lsp.buf.signature_help, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "<leader>fm", function()
			require("conform").format({ async = true, lsp_format = "fallback" })
		end, opts)
	end,
})

local severity = vim.diagnostic.severity
vim.diagnostic.config({
	virtual_text = { prefix = "●" },
	severity_sort = true,
	signs = {
		text = {
			[severity.ERROR] = "\u{f057} ",
			[severity.WARN] = "\u{f071} ",
			[severity.HINT] = "\u{f0335} ",
			[severity.INFO] = "\u{f05a} ",
		},
	},
})

local progress = {}
vim.api.nvim_create_autocmd("LspProgress", {
	group = vim.api.nvim_create_augroup("izvim.lsp-progress", { clear = true }),
	callback = function(ev)
		local value = ev.data.params.value
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if not client or type(value) ~= "table" then
			return
		end

		local key = ev.data.client_id .. ":" .. tostring(ev.data.params.token)
		local state = progress[key] or {}
		local done = value.kind == "end"

		state.title = value.title or state.title
		state.id = vim.api.nvim_echo({ { value.message or (done and "done" or "") } }, false, {
			id = state.id,
			kind = "progress",
			source = client.name,
			title = state.title,
			status = done and "success" or "running",
			percent = done and 100 or value.percentage,
		})

		progress[key] = not done and state or nil
	end,
	desc = "Show LSP progress",
})

local servers = {
	-- keep-sorted start block=yes newline_separated=yes
	astro = {},

	bashls = {},

	cssls = {},

	emmet_language_server = {
		filetypes = {
			"astro",
			"css",
			"html",
			"javascript",
			"javascriptreact",
			"typescriptreact",
		},
	},

	html = {},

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

	lua_ls = {
		settings = {
			Lua = {
				diagnostics = {
					globals = { "vim" },
				},
				hint = {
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

	tailwindcss = {
		filetypes = {
			"astro",
			"javascriptreact",
			"typescriptreact",
			"html",
			"css",
		},
	},

	ts_ls = {},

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
			},
		},
	},
	-- keep-sorted end
}

for server, config in pairs(servers) do
	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end
