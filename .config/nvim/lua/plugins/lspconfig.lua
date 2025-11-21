return {
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        opts = {
            inlay_hints = { enabled = true },
        },
        config = function()
            local lspconfig = require("lspconfig")
            local capabilities = vim.lsp.protocol.make_client_capabilities()
            --capabilities = vim.tbl_deep_extend("force", capabilities, require("cmp_nvim_lsp").default_capabilities())

            --- local on_attach = function(_client, _bufnr)
            ---     -- other configuration options
            --- end

            vim.api.nvim_set_keymap("n", "gd", "<cmd>lua vim.lsp.buf.definition()<CR>", { noremap = true, silent = true })

            vim.keymap.set('n', 'gk', function()
                local new_config = not vim.diagnostic.config().virtual_lines
                vim.diagnostic.config({ virtual_lines = new_config })
            end, { desc = 'Toggle diagnostic virtual_lines' })

            vim.keymap.set('n', 'gl', function()
                vim.diagnostic.open_float({ border = "single" })
            end, { desc = 'Toggle diagnostic in a floating window' })

            lspconfig.lua_ls.setup({
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                            disable = { "different-requires" },
                        },
                    },
                },
            })

            lspconfig.tailwindcss.setup({
                on_attach = on_attach,
                capabilities = capabilities,
                filetypes = { "astro", "javascript", "typescript", "react" },
                settings = {
                    tailwindCSS = {
                        includeLanguages = {
                            templ = "html",
                        },
                    },
                },
            })

            lspconfig.pylsp.setup({})

            --lspconfig.rust_analyzer.setup {
            --    settings = {
            --        ['rust-analyzer'] = {}
            --    },
            --}

            --lspconfig.solang.setup {
            --    -- cmd = { "solang", "language-server", "--target", "evm", "--importpath", "node_modules/" }
            --    cmd = { "solang", "language-server", "--importpath", ".", result, " --target", "evm" }
            --}

            lspconfig.solidity.setup {
                cmd = { 'nomicfoundation-solidity-language-server', '--stdio' },
                filetypes = { 'solidity' },
                root_dir = require("lspconfig.util").find_git_ancestor,
                single_file_support = true,
            }

            --lspconfig.nil_ls.setup({
            --    on_attach = on_attach,
            --    capabilities = capabilities,
            --})

            lspconfig.ts_ls.setup({})

            lspconfig.html.setup({
                capabilities = capabilities,
                filetypes = { "html" },
            })

            lspconfig.htmx.setup({
                capabilities = capabilities,
                filetypes = { "html" },
            })

            -- vim.api.nvim_create_autocmd("BufWritePre", {
            --     pattern = { "*.ts", "*.js", "*.rs", "*.lua", "*.py" },
            --     buffer = buffer,
            --     callback = function()
            --         vim.lsp.buf.format { async = false }
            --     end
            -- })
        end,
    },
}



--local lsp = require('lsp-zero').preset({})
--
--lsp.on_attach(function(_, bufnr)
--    lsp.default_keymaps({ buffer = bufnr })
--end)
--
--lsp.preset("recommended")
--lsp.ensure_installed({ 'ts_ls', 'eslint', 'rust_analyzer', 'lua_ls' })
---- (Optional) Configure lua language server for neovim
--require('lspconfig').lua_ls.setup(lsp.nvim_lua_ls())
--
--lsp.setup()
--
---- lsp config
--local lspconfig = require('lspconfig')
--
---- this command fetched the remappings txt and translates them into a line for solang
--local result = vim.fn.system("awk '{printf \" --importmap %s \", $0}' ./remappings.txt")
--
----lspconfig.solang.setup {
----    -- cmd = { "solang", "language-server", "--target", "evm", "--importpath", "node_modules/" }
----    cmd = { "solang", "language-server", "--importpath", ".", result, " --target", "evm" }
----}
--
--lspconfig.solidity.setup {
--    cmd = { 'nomicfoundation-solidity-language-server', '--stdio' },
--    filetypes = { 'solidity' },
--    root_dir = require("lspconfig.util").find_git_ancestor,
--    single_file_support = true,
--}
--
--
----lspconfig.denols.setup {}
--
--lspconfig.ts_ls.setup {}
--
--lspconfig.eslint.setup {}
--lspconfig.rust_analyzer.setup {
--    -- Server-specific settings. See `:help lspconfig-setup`
--    settings = {
--        ['rust-analyzer'] = {}
--        -- completion.snippets.custom = {
--        --      "Arc::new": {
--        --         "postfix": "arc",
--        --         "body": "Arc::new(${receiver})",
--        --         "requires": "std::sync::Arc",
--        --         "description": "Put the expression into an `Arc`",
--        --         "scope": "expr"
--        --     },
--        -- },
--        -- },
--    },
--}
--
--
--vim.api.nvim_create_autocmd("BufWritePre", {
--    pattern = { "*.ts", "*.js", "*.rs", "*.lua" },
--    buffer = buffer,
--    callback = function()
--        vim.lsp.buf.format { async = false }
--    end
--})
--
--local cmp = require('cmp')
--local cmp_action = require('lsp-zero').cmp_action()
--
--cmp.setup({
--    mapping = {
--        -- `Enter` key to confirm completion
--        ['<CR>'] = cmp.mapping.confirm({ select = false }),
--
--        -- Ctrl+Space to trigger completion menu
--        ['<C-Space>'] = cmp.mapping.complete(),
--
--        -- Navigate between snippet placeholder
--        ['<C-f>'] = cmp_action.luasnip_jump_forward(),
--        ['<C-b>'] = cmp_action.luasnip_jump_backward(),
--    }
--})
