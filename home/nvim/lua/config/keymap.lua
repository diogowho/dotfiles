vim.g.mapleader = " "

local map = function(mode, lhs, rhs)
	vim.keymap.set(mode, lhs, rhs, { silent = true })
end

-- move lines
map("n", "<M-j>", "<cmd>m .+1<cr>==") -- move line down
map("n", "<M-k>", "<cmd>m .-2<cr>==") -- move line up
map("v", "<M-j>", ":m '>+1<cr>gv=gv") -- move selection down
map("v", "<M-k>", ":m '<-2<cr>gv=gv") -- move selection up

-- visual indent
map("v", "<", "<gv")
map("v", ">", ">gv")

map("n", "<Esc>", "<cmd>nohlsearch<cr>")

map("n", "<leader>u", function()
	vim.cmd.packadd("nvim.undotree")
	require("undotree").open()
end)

map("n", "<C-s>", "<cmd>w<cr>")
