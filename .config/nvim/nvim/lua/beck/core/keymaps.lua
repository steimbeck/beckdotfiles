-- set leader key to space
vim.g.mapleader = " "

local keymap = vim.keymap -- for conciseness

---------------------
-- General Keymaps -------------------

-- use jk to exit insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })

-- clear search highlights
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- delete single character without copying into register
-- keymap.set("n", "x", '"_x')

-- increment/decrement numbers
keymap.set("n", "<leader>+", "<C-a>", { desc = "Increment number" }) -- increment
keymap.set("n", "<leader>-", "<C-x>", { desc = "Decrement number" }) -- decrement

-- window management
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab



------------------------------------------ colorsheme--------------------------------------------------------



local theme = require("beck.core.theme")

-- Charger le thème sauvegardé au démarrage
theme.load_saved()

-- Raccourcis
vim.keymap.set("n", "<leader>tt", theme.toggle, { desc = "Toggle theme (next)" })
vim.keymap.set("n", "<leader>tT", theme.previous, { desc = "Toggle theme (previous)" })
vim.keymap.set("n", "<leader>ts", theme.select, { desc = "Select theme" })
vim.keymap.set("n", "<leader>tc", theme.show_current, { desc = "Show current theme" })

-- Raccourcis directs
vim.keymap.set("n", "<leader>t1", function() theme.load(1) end, { desc = "Tokyonight" })
vim.keymap.set("n", "<leader>t2", function() theme.load(2) end, { desc = "Catppuccin" })
vim.keymap.set("n", "<leader>t3", function() theme.load(3) end, { desc = "Rose Pine" })
vim.keymap.set("n", "<leader>t4", function() theme.load(4) end, { desc = "Dracula" })





 
