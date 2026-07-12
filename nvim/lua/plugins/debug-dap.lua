return {
    -- Core nvim-dap plugin
    "mfussenegger/nvim-dap",
    -- UI for nvim-dap
    "rcarriga/nvim-dap-ui",
    -- Virtual text (optional, but helpful)
    "theHamsta/nvim-dap-virtual-text",
    -- Helper for managing debug adapters via Mason
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = {
        -- Mason for managing language-specific adapters
        "mason-org/mason.nvim",
        "nvim-treesitter/nvim-treesitter",
    },
    config = function()
        require("mason").setup()
        require("mason-nvim-dap").setup({
            ensure_installed = { "debugpy", "codelldb" },
            automatic_installation = true,
            handlers = {
                function(config)
                    require("mason-nvim-dap").default_setup(config)
                end,
            },
        })
    end
}
