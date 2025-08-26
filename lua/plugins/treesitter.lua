return {
  ----------------------------------------------------------------------
  -- Treesitter
  ----------------------------------------------------------------------
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = {
          "lua", "javascript", "typescript", "tsx", "json",
          "html", "css", "vue", "python", "dockerfile", "yaml",
          "proto", "csv",
        },
        highlight = { enable = true },
        indent = { enable = true },
      }
    end,
  },

}
