return {
  ----------------------------------------------------------------------
  -- Linting (nvim-lint)
  ----------------------------------------------------------------------
  {
    "mfussenegger/nvim-lint",
    config = function()
      require("lint").linters_by_ft = {
        python = { "pylint" },
        dockerfile = { "hadolint" },
        yaml = { "yamllint" },
      }
      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        callback = function() require("lint").try_lint() end,
      })
    end,
  },

}
