return {
  'Wansmer/symbol-usage.nvim',
  event = 'LspAttach',
  config = function()
    require('symbol-usage').setup({
		references = { enabled = true, include_declaration = false },
		definition = { enabled = true },
		implementation = { enabled = true },
	})
  end
}
