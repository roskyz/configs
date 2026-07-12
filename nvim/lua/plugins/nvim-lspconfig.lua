return {
    'neovim/nvim-lspconfig',
    config = function()
        -- Setup language servers.

        -- Lua
        vim.lsp.enable('lua_ls')
        vim.lsp.config('lua_ls', {
            on_init = function(client)
                if client.workspace_folders then
                    local path = client.workspace_folders[1].name
                    if
                        path ~= vim.fn.stdpath('config')
                        and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
                    then
                        return
                    end
                end

                client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
                    runtime = {
                        -- Tell the language server which version of Lua you're using (most
                        -- likely LuaJIT in the case of Neovim)
                        version = 'LuaJIT',
                        -- Tell the language server how to find Lua modules same way as Neovim
                        -- (see `:h lua-module-load`)
                        path = {
                            'lua/?.lua',
                            'lua/?/init.lua',
                        },
                    },
                    -- Make the server aware of Neovim runtime files
                    workspace = {
                        checkThirdParty = false,
                        library = {
                            vim.env.VIMRUNTIME
                            -- Depending on the usage, you might want to add additional paths
                            -- here.
                            -- '${3rd}/luv/library'
                            -- '${3rd}/busted/library'
                        }
                        -- Or pull in all of 'runtimepath'.
                        -- NOTE: this is a lot slower and will cause issues when working on
                        -- your own configuration.
                        -- See https://github.com/neovim/nvim-lspconfig/issues/3189
                        -- library = {
                        --   vim.api.nvim_get_runtime_file('', true),
                        -- }
                    }
                })
            end,
            settings = {
                Lua = {}
            }
        })

        -- Rust
        vim.lsp.enable('rust_analyzer')
        vim.lsp.config('rust_analyzer', {
            -- Server-specific settings. See `:help lspconfig-setup`
            settings = {
                ["rust-analyzer"] = {
                    cargo = {
                        features = "all",
                    },
                    checkOnSave = {
                        enable = true,
                    },
                    check = {
                        command = "clippy",
                    },
                    imports = {
                        group = {
                            enable = false,
                        },
                    },
                    completion = {
                        postfix = {
                            enable = false,
                        },
                    },
                },
            },
        })

        -- Golang
        vim.lsp.enable('gopls')
        vim.lsp.enable('golangci_lint_ls')

        -- Python
        if vim.fn.executable('ruff-lsp') == 1 then
            vim.lsp.enable('ruff_lsp')
        end

        -- Solidity
        vim.lsp.enable('solc')

        -- Bash
        if vim.fn.executable('bash-language-server') == 1 then
            vim.lsp.enable('bashls')
        end

        -- Global mappings.
        -- See `:help vim.diagnostic.*` for documentation on any of the below functions
		vim.diagnostic.config({ jump = { on_jump = function()
			vim.diagnostic.open_float()
		end,
  },
})
        vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float)
        -- vim.keymap.set('n', '[d', vim.diagnostic.goto_prev)
        -- vim.keymap.set('n', ']d', vim.diagnostic.goto_next)
        vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1, float = true }) end)
        vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1, float = true }) end)
        vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist)

        -- Use LspAttach autocommand to only map the following keys
        -- after the language server attaches to the current buffer
        vim.api.nvim_create_autocmd('LspAttach', {
            group = vim.api.nvim_create_augroup('UserLspConfig', {}),
            callback = function(ev)
                -- Enable completion triggered by <c-x><c-o>
                vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

                -- Buffer local mappings.
                -- See `:help vim.lsp.*` for documentation on any of the below functions
                local opts = { buffer = ev.buf }
                vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
                -- vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
                vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
                -- vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
                vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
                vim.keymap.set('n', '<leader>wa', vim.lsp.buf.add_workspace_folder, opts)
                vim.keymap.set('n', '<leader>wr', vim.lsp.buf.remove_workspace_folder, opts)
                vim.keymap.set('n', '<leader>wl', function()
                    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
                end, opts)
                --vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
                vim.keymap.set('n', '<leader>r', vim.lsp.buf.rename, opts)
                vim.keymap.set({ 'n', 'v' }, '<leader>a', vim.lsp.buf.code_action, opts)
                -- vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
                vim.keymap.set('n', '<leader>f', function()
                    vim.lsp.buf.format { async = true }
                end, opts)

                -- Use Lspsaga
                vim.keymap.set('n', 'gd', '<cmd>Lspsaga goto_definition<CR>', opts)
                vim.keymap.set('n', 'gD', '<cmd>Lspsaga peek_definition<CR>', opts)
                vim.keymap.set('n', 'gi', '<cmd>Lspsaga finder imp<CR>', opts)
                -- default search results shown: 'ref+imp'
                vim.keymap.set('n', 'gr', '<cmd>Lspsaga finder<CR>', opts)
                vim.keymap.set('n', 'ca', '<cmd>Lspsaga code_action<CR>', opts)

                local client = vim.lsp.get_client_by_id(ev.data.client_id)

                -- TODO: find some way to make this only apply to the current line.
                if client.server_capabilities.inlayHintProvider then
                    vim.lsp.inlay_hint.enable(true, { bufnr = 0 })
                end

                -- None of this semantics tokens business.
                -- https://www.reddit.com/r/neovim/comments/143efmd/is_it_possible_to_disable_treesitter_completely/
                client.server_capabilities.semanticTokensProvider = nil
            end,
        })
    end
}
