return {
  {
    "mason-org/mason.nvim",
    opts = {
      firewall = {enabled = true},
      ui = {
          icons = {
                package_installed = "✓",
                package_pending = "➜",
                package_uninstalled = "✗"
          }
      },
    }
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {},
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
    },
  },

  {
    "neovim/nvim-lspconfig",
    event = "BufReadPre",
    config = function()
      -- Native LSP setup
      vim.lsp.config("clangd", {
        cmd = { "clangd", "--offset-encoding=utf-16" },
        root_markers = { ".git", "compile_commands.json" },
      })

      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { library = vim.api.nvim_get_runtime_file("", true) },
          },
          telemetry = {enable = false}
        },
      })

      vim.lsp.enable({ "clangd", "lua_ls" })
    end,
  },
}
