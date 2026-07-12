-------------------------------------------------------------------------------
--
-- plugin configuration
--
-------------------------------------------------------------------------------
-- grab the manager
-- https://github.com/folke/lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

local plugin_specs = {
	-- main color scheme
	{ import = "plugins.theme-gruvbox" },
	-- syntax highlighting
	{ import = "plugins.nvim-treesitter" },
	-- nice bar at the bottom
	{ import = "plugins.lightline" },
	-- quick navigation
	{ import = "plugins.leap" },
	-- better % for matching text
	{ import = "plugins.vim-matchup" },
	-- auto-cd to root of git project (alter 'airblade/vim-rooter')
	{ import = "plugins.nvim-rooter" },
	-- improve lsp experience
	{ import = "plugins.lspsaga" },
	-- fzf support
	{ import = "plugins.fzf-lua" },
	-- lsp config (finnaly get rid of 'YouCompleteMe')
	{ import = "plugins.nvim-lspconfig" },
	-- lsp-based code-completion
	{ import = "plugins.nvim-cmp" },
	-- inline function signatures
	{ import = "plugins.lsp-signature" },
	-- language support
	{ import = "plugins.languages" },
	-- outline window for skimming
	{ import = "plugins.aerial" },
	-- todo highlighting
	{ import = "plugins.todo-comments" },
	-- displaying reference and definition information
	{ import = "plugins.lsp-lens" },
	{ import = "plugins.symbol-usage" },
	-- progress notifications
	{ import = "plugins.fidget" },
	-- highlighting other uses of the word under the cursor 
	{ import = "plugins.vim-illuminate" },
	-- color highlighter
	{ import = "plugins.nvim-colorizer" },
	-- keymaps hinter
	{ import = "plugins.which-key" },
	-- dap: Debug Adapter Protocol 
	{ import = "plugins.debug-dap" },
	-- mini plugins gallery
	{ import = "plugins.mini" },
}


-- then, setup!
require("lazy").setup {
    spec = plugin_specs,
    ui = {
        border = "rounded",
        title = "IAM NOT LAZY",
        title_pos = "center",
    },
    rocks = {
        enabled = false,
        hererocks = false,
    },
}
