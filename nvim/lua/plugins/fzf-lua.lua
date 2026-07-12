return {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function ()
		vim.keymap.set("n", "<leader>fi", "<cmd>FzFLua files<CR>")
		vim.keymap.set("n", "<leader>fb", "<cmd>FzFLua buffers<CR>")
		vim.keymap.set("n", "<leader>fd", "<cmd>FzFLua diagnostics_document<CR>")
		vim.keymap.set("n", "<leader>FD", "<cmd>FzFLua diagnostics_workspace<CR>")
		vim.keymap.set("n", "<leader>fs", "<cmd>FzFLua spell_suggest<CR>")
		vim.keymap.set("n", "<leader>fo", "<cmd>FzFLua resume<CR>")

		vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>")
		vim.keymap.set("n", "<leader>fc", "<cmd>FzfLua grep_curbuf<CR>")
		vim.keymap.set("n", "<leader>fr", "<cmd>FzfLua lsp_references<CR>")
		vim.keymap.set("n", "<leader>fw", "<cmd>FzfLua grep_cword<CR>")
		vim.keymap.set("n", "<leader>FW", "<cmd>FzfLua grep_cWORD<CR>")
	end
}
