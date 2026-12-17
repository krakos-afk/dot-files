local o = vim.opt


o.showtabline = 0
o.relativenumber = false
o.number = true
o.tabstop = 2
o.shiftwidth = 2
o.softtabstop = 2
o.expandtab = true
o.wrap = false
o.signcolumn = "yes"
o.completeopt = { "menuone", "noselect", "popup" }
o.autocomplete = false
o.pumheight = 15
o.winborder = "rounded"
o.undofile = true
o.ignorecase = true
o.smartcase = true
o.swapfile = false
o.termguicolors = true
o.splitbelow = true
o.splitright = true
o.cursorline = true
o.scrolloff = 8
o.clipboard = "unnamedplus"
o.foldmethod = "indent"
o.foldlevelstart = 99

vim.lsp.inlay_hint.enable(false)
o.laststatus = 3
