return {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {},
    -- Optional dependencies
    delete_to_trash = true,
    prompt_save_on_select_new_entry = true,

    --skip_confirm_for_simple_edits = false,
    -- dependencies = { { "echasnovski/mini.icons", opts = {} } },
    config = function()
        vim.keymap.set("n", "<space>p", function()
            require("oil").toggle_float()
        end)
        require("oil").setup()
    end,
}
