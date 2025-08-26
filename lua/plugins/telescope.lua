return {
  ----------------------------------------------------------------------
  -- Telescope
  ----------------------------------------------------------------------
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")

      telescope.setup {
        defaults = {
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          case_mode = "smart_case",
          file_ignore_patterns = {
            "node_modules/", "%.lock", "dist/", "build/", "%.git/",
            "__pycache__/", "env/", "venv/", ".mypy_cache/",
            ".pytest_cache/", ".ruff_cache/", ".tox/", "coverage/",
            ".next/", "out/", "target/",
          },
        },
        pickers = {
          find_files = { hidden = true },
          live_grep = { hidden = true },
        },
        extensions = {
          fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
          },
        },
      }

      pcall(telescope.load_extension, "fzf")

      ------------------------------------------------------------------
      -- 🔑 Telescope Keymaps (standard community defaults)
      ------------------------------------------------------------------
      local builtin = require("telescope.builtin")
      local map = vim.keymap.set
      local opts = { noremap = true, silent = true }

      map("n", "<leader>ff", builtin.find_files, opts)   -- Find files
      map("n", "<leader>fg", builtin.live_grep, opts)    -- Grep text
      map("n", "<leader>fb", builtin.buffers, opts)      -- Open buffers
      map("n", "<leader>fh", builtin.help_tags, opts)    -- Help docs
    end,
  },
}
