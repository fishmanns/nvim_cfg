return 
  {
    {
      "mason-org/mason.nvim",
      opts = {},
      config = function()
        require("mason").setup()
      end
    },
    {
      "mason-org/mason-lspconfig.nvim",
      opts = {},
      dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
      },
      config = function()
        require("mason-lspconfig").setup(
          {
            ensure_installed = {
              "lua_ls",
              "cmake",
              "clangd",
              "pyright",
              "yamlls",
              "bashls",
              "marksman"
            }
          }
        )
      end
    },
    {
      "neovim/nvim-lspconfig",
      config = function()
        vim.lsp.enable('lua_ls')
        vim.lsp.enable('cmake')
        vim.lsp.enable('clangd')
        vim.lsp.enable('pyright')
        vim.lsp.enable('yamlls')
        vim.lsp.enable('bashls')
        vim.lsp.enable('marksman')
        vim.keymap.set('n', '<C-b>', vim.lsp.buf.hover, {})
        vim.keymap.set('n', '<C-d>', vim.lsp.buf.definition, {})
        vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
      end
    },
    {
      'nvim-telescope/telescope-ui-select.nvim',
      config = function() 
        require("telescope").setup {
          extensions = {
            ["ui-select"] = {
              require("telescope.themes").get_dropdown {
              }
            }
          }
        }
        require("telescope").load_extension("ui-select")
      end
    }
  }

