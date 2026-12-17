return {
  "echasnovski/mini.nvim",
  version = "*",
  config = function()

    -- Autopairs
    require("mini.pairs").setup()
     
    -- Surround (mappings for adding/changing brackets, quotes, etc.)
    require("mini.surround").setup()
    
    -- Commenting
    require("mini.comment").setup()
  end,
}
