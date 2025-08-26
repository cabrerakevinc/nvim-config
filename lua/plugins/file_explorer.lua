return {
  ----------------------------------------------------------------------
  -- File explorer (Neo-tree)
  ----------------------------------------------------------------------

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup {
        filesystem = {
          filtered_items = {
            hide_dotfiles = false,
            hide_gitignored = false,
          },
        },
      }

      -- Custom highlight for ignored files (Neo-tree already applies this group)
      vim.cmd [[
      highlight NeoTreeGitIgnored guifg=#808080 gui=italic
    ]]

      -- Leader-e mapping for toggle
      vim.keymap.set("n", "<leader>e", ":Neotree toggle<CR>", { noremap = true, silent = true })
    end,
  },
}
