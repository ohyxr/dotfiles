vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.termguicolors = true
opt.showmode = false

if string.find(vim.o.shell, "bash") then
  vim.opt.shellcmdflag = "-c"
  vim.opt.shellxquote = ""
  vim.opt.shellslash = true
end

vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", {desc = "Save file"})
local opts = { noremap = true, silent = true }

vim.keymap.set({ "n", "t" }, "<C-h>", [[<C-\><C-n><C-w>h]], vim.tbl_extend("force", opts, { desc = "Move to left split" }))
vim.keymap.set({ "n", "t" }, "<C-j>", [[<C-\><C-n><C-w>j]], vim.tbl_extend("force", opts, { desc = "Move to lower split" }))
vim.keymap.set({ "n", "t" }, "<C-k>", [[<C-\><C-n><C-w>k]], vim.tbl_extend("force", opts, { desc = "Move to upper split" }))
vim.keymap.set({ "n", "t" }, "<C-l>", [[<C-\><C-n><C-w>l]], vim.tbl_extend("force", opts, { desc = "Move to right split" }))

require("config.lazy")

