return {

  ----------------------------------------------------------------------
  -- Formatting (Conform)
  ----------------------------------------------------------------------
  {
    "stevearc/conform.nvim",
    config = function()
      local conform = require("conform")

      conform.setup {
        formatters_by_ft = {
          javascript = { "prettierd" },
          typescript = { "prettierd" },
          javascriptreact = { "prettierd" },
          typescriptreact = { "prettierd" },
          vue = { "prettierd" },
          json = { "prettierd" },
          html = { "prettierd" },
          css = { "prettierd" },
          lua = { "stylua" },
          python = { "black" },
          yaml = { "prettierd" },
          proto = { "buf" },
          dockerfile = {}, -- lint-only
        },
      }

      -- Command: :Format
      vim.api.nvim_create_user_command("Format", function()
        conform.format { async = true, lsp_fallback = true }
      end, {})
    end,
  },
}
