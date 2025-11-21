return {
    "nvim-tree/nvim-tree.lua",
    ---@module 'nvim-tee'
    requires = {
        'nvim-tree/nvim-web-devicons', -- optional
    },

    config = function()
        local api = require('nvim-tree.api')
        vim.keymap.set('n', '<leader>e', api.tree.toggle, {})
        require('nvim-tree').setup()
    end,
}
