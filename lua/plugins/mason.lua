return {

  ----------------------------------------------------------------------
  -- Mason
  ----------------------------------------------------------------------
  {
    "williamboman/mason.nvim",
    lazy = false,
    config = function()
      require("mason").setup()
    end,
  },
  ----------------------------------------------------------------------
  -- Mason LSP + LSPConfig
  ----------------------------------------------------------------------

  {
    "williamboman/mason-lspconfig.nvim",
    lazy = false,
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup {
        ensure_installed = {
          "ts_ls", "eslint", "jsonls", "html", "cssls",
          "tailwindcss", "emmet_ls", "pyright",
          "dockerls", "yamlls", "marksman", "lua_ls",
        },
      }

      local lspconfig = require("lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- 🔑 on_attach: where LSP keymaps live
      local on_attach = function(_, bufnr)
        local opts = { noremap = true, silent = true, buffer = bufnr }
        local keymap = vim.keymap.set

        -- Go to
        keymap("n", "gd", vim.lsp.buf.definition, opts)
        keymap("n", "gD", vim.lsp.buf.declaration, opts)
        keymap("n", "gi", vim.lsp.buf.implementation, opts)
        keymap("n", "gr", vim.lsp.buf.references, opts)

        -- Hover & signature
        keymap("n", "K", vim.lsp.buf.hover, opts)
        keymap("n", "<C-k>", vim.lsp.buf.signature_help, opts)

        -- Rename & code actions
        keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
        keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)

        -- Diagnostics
        keymap("n", "gl", vim.diagnostic.open_float, opts)
        keymap("n", "[d", vim.diagnostic.goto_prev, opts)
        keymap("n", "]d", vim.diagnostic.goto_next, opts)
      end

      -- Standard servers
      for _, server in ipairs({
        "ts_ls", "eslint", "jsonls", "html", "cssls",
        "tailwindcss", "emmet_ls", "pyright", "dockerls",
        "yamlls", "marksman", "lua_ls"
      }) do
        lspconfig[server].setup {
          capabilities = capabilities,
          on_attach = on_attach,
        }
      end

      -- Volar (Vue) special setup
      lspconfig.volar.setup {
        filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
        capabilities = capabilities,
        on_attach = on_attach,
        init_options = {
          typescript = {
            tsdk = vim.fn.stdpath("data")
                .. "/mason/packages/typescript-language-server/node_modules/typescript/lib",
          },
        },
      }
    end,
  },
}
