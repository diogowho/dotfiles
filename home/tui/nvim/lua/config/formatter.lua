require("formatter").setup({
	filetype = {
		-- keep-sorted start
		astro = { require("formatter.filetypes.typescript").prettierd },
		go = { require("formatter.filetypes.go").gofmt },
		html = { require("formatter.filetypes.html").prettierd },
		javascript = { require("formatter.filetypes.javascript").prettierd },
		json = { require("formatter.filetypes.json").prettierd },
		lua = { require("formatter.filetypes.lua").stylua },
		nix = { require("formatter.filetypes.nix").nixfmt },
		sh = { require("formatter.filetypes.sh").shfmt },
		terraform = { require("formatter.filetypes.terraform").tofufmt },
		typescript = { require("formatter.filetypes.typescript").prettierd },
		typescriptreact = { require("formatter.filetypes.typescript").prettierd },
		yaml = { require("formatter.filetypes.yaml").yamlfmt },
		-- keep-sorted end
	},
})

local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd
augroup("__formatter__", { clear = true })
autocmd("BufWritePost", {
	group = "__formatter__",
	command = ":FormatWrite",
})
