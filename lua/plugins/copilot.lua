return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    event = "InsertEnter",
    config = function()
      require("copilot").setup({
        suggestion = {
          enabled = true,
          auto_trigger = true,
          keymap = {
            next = "<C-]>",     -- cycle to next
            prev = "<C-[>",     -- cycle to previous
            dismiss = "<C-\\>", -- dismiss current suggestion
          },
        },
        panel = {
          enabled = true,
          auto_refresh = true,
          keymap = {
            jump_prev = "[[",
            jump_next = "]]",
            accept = "<CR>",
            refresh = "gr",
            open = "<M-CR>",
          },
        },
      })

      ------------------------------------------------------------------
      -- Smart <Tab>: Copilot > nvim-cmp > fallback
      ------------------------------------------------------------------
      local cmp = require("cmp")
      local copilot_suggestion = require("copilot.suggestion")

      vim.keymap.set("i", "<Tab>", function()
        if copilot_suggestion.is_visible() then
          copilot_suggestion.accept()
        elseif cmp.visible() then
          cmp.confirm({ select = true })
        else
          vim.api.nvim_feedkeys(
            vim.api.nvim_replace_termcodes("<Tab>", true, false, true),
            "n",
            true
          )
        end
      end, { silent = true })
    end,
  },

  {
    "zbirenbaum/copilot-cmp",
    dependencies = { "zbirenbaum/copilot.lua" },
    config = function()
      require("copilot_cmp").setup()
    end,
  },

  {
    "AndreM222/copilot-lualine",
    dependencies = { "zbirenbaum/copilot.lua", "nvim-lualine/lualine.nvim" },
    config = function()
      require("lualine").setup({
        sections = {
          lualine_c = {
            "filename",
            require("copilot-lualine").component,
          },
        },
      })
    end,
  },
}

