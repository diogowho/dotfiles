vim.api.nvim_create_autocmd("VimResized", {
	command = "wincmd =",
	desc = "Automatically resize windows when the host window size changes.",
})
