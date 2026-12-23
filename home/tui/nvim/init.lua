vim.cmd("source ~/.vimrc")
vim.opt.laststatus = 3
require("lsp")

require("config.completion")
require("config.formatter")
require("config.lualine")
require("config.mini")
require("config.telescope")
require("config.theme")
require("config.utils")
