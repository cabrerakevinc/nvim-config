-- ==============================
-- basic settings
-- ==============================
vim.g.mapleader = " " -- space as leader key
vim.g.maplocalleader = " "

vim.opt.number = true         -- show line numbers
vim.opt.relativenumber = true -- relative line numbers
vim.opt.tabstop = 2           -- tab = 2 spaces
vim.opt.shiftwidth = 2        -- indent = 2 spaces
vim.opt.expandtab = true      -- use spaces instead of tabs
vim.opt.termguicolors = true  -- better colors
vim.opt.cursorline = true     -- highlight current line
vim.opt.smartindent = true    -- auto indent new lines smartly
-- ==============================
-- bootstrap lazy.nvim (plugin manager)
-- ==============================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- ==============================
-- plugins
-- ==============================
require("lazy").setup("plugins")

-- ==============================
-- plugins
-- ==============================
require("configs.keymaps")
