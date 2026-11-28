
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.termguicolors = true

if string.find(vim.o.shell, "bash") then
  vim.opt.shellcmdflag = "-c"
  vim.opt.shellxquote = ""
  vim.opt.shellslash = true
end

local kmap = vim.keymap.set
kmap("n", "<leader>w", "<cmd>w<CR>", {desc = "Save file"})

require("config.lazy")

