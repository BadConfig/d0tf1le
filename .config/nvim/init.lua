-- Set leader key
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.scrolloff = 3

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end

vim.g.lua_snippets_path = vim.fn.stdpath("config") .. "/lua/snippets/"
local autocmd = vim.api.nvim_create_autocmd

vim.opt.rtp:prepend(lazypath)

-- Set highlight on search
vim.o.hlsearch = false

-- Make line numbers default
vim.wo.number = true

-- Tabs vs spaces
vim.o.tabstop = 2      -- A TAB character looks like 4 spaces
vim.o.expandtab = true -- Pressing the TAB key will insert spaces instead of a TAB character
vim.o.softtabstop = 2  -- Number of spaces inserted instead of a TAB character
vim.o.shiftwidth = 2   -- Number of spaces inserted when indenting

-- Enable mouse mode
vim.o.mouse = "a"

-- Sync clipboard between OS and Neovim.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
-- vim.o.clipboard = "unnamedplus"

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep signcolumn on by default
vim.wo.signcolumn = "yes"

-- Decrease update time
vim.o.updatetime = 250
vim.o.timeoutlen = 300

-- Set completeopt to have a better completion experience
vim.o.completeopt = "menuone,noselect"

-- Set terminal gui colors to true
vim.o.termguicolors = true

-- add binaries installed by mason.nvim to path
local is_windows = vim.loop.os_uname().sysname == "Windows_NT"
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin" .. (is_windows and ";" or ":") .. vim.env.PATH


local function map(mode, lhs, rhs, opts)
    local options = { noremap = true, silent = true }
    if opts then
        options = vim.tbl_extend('force', options, opts)
    end
    vim.api.nvim_set_keymap(mode, lhs, rhs, options)
end

map('n', '<C-h>', '<C-w>h')
map('n', '<C-j>', '<C-w>j')
map('n', '<C-k>', '<C-w>k')
map('n', '<C-l>', '<C-w>l')

vim.opt.guicursor = ""

vim.opt.nu = true
--vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

--vim.opt.hlsearach = false
vim.opt.incsearch = true

vim.opt.fillchars = 'eob: '

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50

vim.opt.colorcolumn = "80"

-- greatest remap ever
vim.keymap.set("x", "<leader>p", [["_dP]])

vim.diagnostic.config({
    virtual_text = true,
})




--vim.g.rustaceanvim = {
--            tools = {
--                autoSetHints = true,
--                inlay_hints = {
--                    show_parameter_hints = true,
--                    parameter_hints_prefix = "in: ", -- "<- "
--                    other_hints_prefix = "out: "     -- "=> "
--                },
--            },
--            server = {
--                on_attach = function(_, bufnr)
--                    vim.cmd.RustLsp({ 'renderDiagnostic', 'cycle' })
--                    vim.keymap.set("n", "<leader>cR", function()
--                        vim.cmd.RustLsp("codeAction")
--                    end, { desc = "Code Action", buffer = bufnr })
--                    vim.keymap.set("n", "<leader>dr", function()
--                        vim.cmd.RustLsp("debuggables")
--                    end, { desc = "Rust Debuggables", buffer = bufnr })
--
--                    -- TODO: make it work
--                    vim.keymap.set('n', 'ge', function()
--                        vim.cmd.RustLsp('openDocs')
--                    end, { desc = 'Toggle expand rust macros', buffer = bufnr })
--
--                    -- TODO: make it work
--                    vim.keymap.set('n', 'gm', function()
--                        vim.cmd.RustLsp('expandMacro')
--                    end, { desc = 'Toggle expand rust macros', buffer = bufnr })
--                end,
--                default_settings = {
--                    -- rust-analyzer language server configuration
--                    ["rust-analyzer"] = {
--                        cargo = {
--                            allFeatures = true,
--                            loadOutDirsFromCheck = true,
--                            buildScripts = {
--                                enable = true,
--                            },
--                        },
--
--                        checkOnSave = {
--                            -- default: `cargo check`
--                            command = "clippy",
--                            allFeatures = true
--                        },
--                        inlayHints = {
--                            lifetimeElisionHints = {
--                                enable = true,
--                                useParameterNames = true
--                            },
--                        },
--
--                        -- Add clippy lints for Rust if using rust-analyzer
--                        --checkOnSave = diagnostics == "rust-analyzer",
--                        -- Enable diagnostics if using rust-analyzer
--                        diagnostics = {
--                            enable = true,
--                        },
--                        procMacro = {
--                            enable = true,
--                            ignored = {
--                                ["async-trait"] = { "async_trait" },
--                                ["napi-derive"] = { "napi" },
--                                ["async-recursion"] = { "async_recursion" },
--                            },
--                        },
--                        files = {
--                            excludeDirs = {
--                                ".direnv",
--                                ".git",
--                                ".github",
--                                ".gitlab",
--                                "bin",
--                                "node_modules",
--                                "target",
--                                "venv",
--                                ".venv",
--                            },
--                        },
--                    },
--                },
--            },
--        }
require("lazy").setup("plugins")
