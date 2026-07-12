local SymbolKind = vim.lsp.protocol.SymbolKind

return {
	-- TODO: waiting for merging the PR to remove the deprecated
	-- https://github.com/VidocqH/lsp-lens.nvim/pull/50
    'worming004/lsp-lens.nvim',
    config = function()
        require'lsp-lens'.setup({
            include_declaration = false,
            sections = {
                definition = false,
                references = true,
                implements = true,
                git_authors = false,
            },
            -- Target Symbol Kinds to show lens information
            target_symbol_kinds = { SymbolKind.Function, SymbolKind.Method, SymbolKind.Interface },
            -- Symbol Kinds that may have target symbol kinds as children
            wrapper_symbol_kinds = { SymbolKind.Class, SymbolKind.Struct },

			-- ident before definitions
			-- https://github.com/VidocqH/lsp-lens.nvim/issues/20
			-- indent_by_lsp = true,
        })
    end
}
