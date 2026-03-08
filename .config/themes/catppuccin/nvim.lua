-- Catppuccin for Neovim
require("catppuccin").setup({
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    transparent_background = true,
    integrations = {
        treesitter = true,
        native_lsp = { enabled = true },
        cmp = true,
        gitsigns = true,
        telescope = true,
        notify = true,
        mini = true,
    },
})

vim.cmd("colorscheme catppuccin")

