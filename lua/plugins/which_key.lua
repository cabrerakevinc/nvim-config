
return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local wk = require("which-key")

      wk.setup({
        plugins = { spelling = true },
        replace = { ["<leader>"] = "SPC" }, -- ✅ replaces deprecated key_labels
      })

      wk.add({
        mode = { "n", "v" },
        { "g", group = "goto" },
        { "]", group = "next" },
        { "[", group = "prev" },
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>f", group = "file" },
        { "<leader>g", group = "git" },
        { "<leader>h", group = "help" },
        { "<leader>n", group = "noice" },
        { "<leader>o", group = "open" },
        { "<leader>q", group = "quit/session" },
        { "<leader>s", group = "search" },
        { "<leader>t", group = "toggle" },
        { "<leader>x", group = "diagnostics/quickfix" },
        { "<leader>w", group = "windows" },
        { "<leader><tab>", group = "tabs" },

        -- ✅ GitHub Copilot (zbirenbaum/copilot.lua)
        { "<leader>cC", "<cmd>Copilot<cr>", desc = "Copilot Command" },
        { "<leader>ce", "<cmd>Copilot enable<cr>", desc = "Enable Copilot" },
        { "<leader>cd", "<cmd>Copilot disable<cr>", desc = "Disable Copilot" },
        { "<leader>cs", "<cmd>Copilot status<cr>", desc = "Copilot Status" },
        { "<leader>cp", "<cmd>Copilot panel<cr>", desc = "Open Copilot Panel" },

        -- Panel keymaps (normal mode)
        { "<leader>c[", "[[", desc = "Copilot Panel Prev" },
        { "<leader>c]", "]]", desc = "Copilot Panel Next" },
        { "<leader>cr", "gr", desc = "Copilot Panel Refresh" },
        { "<leader>co", "<M-CR>", desc = "Copilot Panel Open" },

        -- Insert mode suggestion keymaps (documented for reference)
        { "<C-j>", desc = "Copilot Accept", mode = "i" },
        { "<C-]>", desc = "Copilot Next Suggestion", mode = "i" },
        { "<C-[>", desc = "Copilot Prev Suggestion", mode = "i" },
        { "<C-\\>", desc = "Copilot Dismiss", mode = "i" },
      })
    end,
  },
}
