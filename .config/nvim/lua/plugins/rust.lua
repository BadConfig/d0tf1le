return {
    -- LSP for Cargo.toml
    {
        "Saecki/crates.nvim",
        event = { "BufRead Cargo.toml" },
        opts = {
            completion = {
                crates = {
                    enabled = true,
                },
            },
            lsp = {
                enabled = true,
                actions = true,
                completion = true,
                hover = true,
            },
        },
    },

    -- Add Rust & related to treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        opts = { ensure_installed = { "rust", "ron" } },
    },

    {
        "mrcjkb/rustaceanvim",
        version = "^6",
        --ft = { "rust" },
        lazy = false,
    },

    -- Correctly setup lspconfig for Rust 🚀
    --{
    --    "neovim/nvim-lspconfig",
    --    opts = {
    --        servers = {
    --            rust_analyzer = { enabled = false },
    --        },
    --    },
    --},
}
