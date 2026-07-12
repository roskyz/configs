return {
    'RRethy/vim-illuminate',
    config = function()
        local color = "#555555"
        require('illuminate').configure({
            -- providers: provider used to get references in the buffer, ordered by priority
            providers = { 'lsp', 'regex' },
            -- delay: delay in milliseconds
            delay = 100,
            -- under_cursor: whether or not to illuminate under the cursor
            under_cursor = true,
            -- large_file_cutoff: number of lines at which to use large_file_config
            large_file_cutoff = 10000,
            large_file_overrides = nil,
            min_count_to_highlight = 1,
            case_insensitive_regex = false,
            disable_keymaps = true,
        })

        highligh_groups = { "IlluminatedWord", "IlluminatedCurWord", "IlluminatedWordText", "IlluminatedWordRead", "IlluminatedWordWrite" }
        for _, group in ipairs(highligh_groups) do
            vim.api.nvim_set_hl(0, group, { bg = color })
        end
    end
}
