return{
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
  keys = {
    { "<leader>ff", function() require('telescope.builtin').find_files() end, desc = 'Telescope find files' },
    { "<leader>fg", function() require('telescope.builtin').live_grep() end, desc = 'Telescope live grep' },
    { "<leader>fb", function() require('telescope.builtin').buffers() end, desc = 'Telescope buffers' },
    { "<leader>fh", function() require('telescope.builtin').help_tags() end, desc = 'Telescope help tags' },
  },
  config = function()
    -- Perform any plugin-specific setup here
    require('telescope').setup({
      extensions = {
        fzf = {
          fuzzy = true,
          override_generic_sorter = true,
          override_file_sorter = true,
          case_mode = "smart_case",
        }
      }
    })
    -- Load the extension if installed
    require('telescope').load_extension('fzf')
  end,
}
