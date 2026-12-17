local g = vim.g

local map = vim.keymap.set
local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup("user.cfg", { clear = true })

g.mapleader = " "
g.maplocalleader = " "
g.loaded_netrw = 1
g.loaded_netrwPlugin = 1

map('n', '<leader>e', ':Neotree toggle<CR>', {desc = 'Toggle Neotree', silent = true})

vim.keymap.set('n', '<leader>h', '<C-w>h', { desc = 'Focus left window' })
vim.keymap.set('n', '<leader>j', '<C-w>j', { desc = 'Focus lower window' })
vim.keymap.set('n', '<leader>k', '<C-w>k', { desc = 'Focus upper window' })
vim.keymap.set('n', '<leader>l', '<C-w>l', { desc = 'Focus right window' })


