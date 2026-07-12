return {
	'https://codeberg.org/andyg/leap.nvim',
    keys = false,
    config = function(_, opts)
        local leap = require("leap")
        leap.opts.case_sensitive = false

        -- Add your specific keymaps manually
        vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap-forward-to)", { desc = "Leap Forward to" })
        vim.keymap.set({ "n", "x", "o" }, "S", "<Plug>(leap-backward-to)", { desc = "Leap Backward to" })
        vim.keymap.set({ "n", "x", "o" }, "gs", "<Plug>(leap-from-windows)", { desc = "Leap from Windows" })
    end
}
