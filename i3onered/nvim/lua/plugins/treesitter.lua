--local ts_utils = require 'nvim-treesitter.ts_utils'--

return{
  'nvim-treesitter/nvim-treesitter',
  branch = 'master',
  lazy = false,
  build = ':TSUpdate',
  opts = {
    auto_install = true,

    ensure_installed = {'c', 'lua', 'vim', 'vimdoc'},
    highlight = {
      enable = true,
    additional_vim_regex_highlighting = false,
    },
    indent = {enable = true},

  },
}


