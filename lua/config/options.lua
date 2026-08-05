-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- Forza Neovim a mostrare solo il nome della cartella attuale nel titolo del terminale
vim.opt.title = true
vim.opt.titlestring = "Init.lua" -- Se vuoi una scritta fissa o:
vim.opt.titlestring = vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
