return {
	'nvim-mini/mini.nvim',
	version = false, -- main branch
	config = function()
		-- Text editing
		require('mini.ai').setup()
		require('mini.comment').setup()
		require('mini.pairs').setup()
		require('mini.splitjoin').setup()
		require('mini.surround').setup()

		-- General workflow
		require('mini.cmdline').setup({
			autocomplete = { enable = false }
		})
		require('mini.diff').setup()
		-- alternative for 'rmagatti/auto-session'
		require('mini.sessions').setup({
			file = '.session.vim',
		})

		-- Appearance
		require('mini.icons').setup()
		require('mini.map').setup()
		local starter = require('mini.starter')
		starter.setup({
			items = {
				starter.sections.sessions(5, true),
				starter.sections.recent_files(6, false, true),
				-- custom section
				{
					{ name = 'New File', action = 'enew', section = 'Actions' },
					{ name = 'Update Plugins', action = 'Lazy update', section = 'Actions' },
					{ name = 'Quit', action = 'q', section = 'Actions' },
				},
				-- starter.sections.builtin_actions(),
			},
		})

		-- Other
		require('mini.fuzzy').setup({ cutoff = 20 })
	end
}
