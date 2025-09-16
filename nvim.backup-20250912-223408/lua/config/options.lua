-- Enable Nerd Font in LazyVim
-- Save as ~/.config/nvim/lua/config/options.lua

-- CRITICAL: Enable Nerd Font
vim.g.have_nerd_font = true

-- Basic options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2

-- Remove the problematic fillchars that are causing the error
-- Let LazyVim handle thesevim.notify("Nerd font setting: " .. tostring(vim.g.have_nerd_font))
