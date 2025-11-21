return {
    {
        "hrsh7th/nvim-cmp",
        event = "InsertEnter",
        dependencies = {
            {
                -- snippet plugin
                "L3MON4D3/LuaSnip",
                dependencies = "rafamadriz/friendly-snippets",
                opts = { history = true, updateevents = "TextChanged,TextChangedI" },
                config = function(_, opts)
                    require("plugins.configs.others").luasnip(opts)
                end,
            },
            -- autopairing of (){}[] etc
            "saadparwaiz1/cmp_luasnip",
            "hrsh7th/cmp-nvim-lua",
            "hrsh7th/cmp-nvim-lsp",
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
        },
        opts = function()
            local c = require("plugins.configs.cmp")
            c.window.completion.border = 'single'
            c.window.completion.scrollbar = true
            c.window.documentation.border = 'single'
            c.window.documentation.scrollbar = true
            return c
        end,
        config = function(_, opts)
            require("cmp").setup(opts)
        end,
    },
}
