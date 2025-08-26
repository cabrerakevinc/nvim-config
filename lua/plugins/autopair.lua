return {
  -- 🔒 Auto Pairs (nvim-autopairs)
  -- Automatically inserts matching pairs: (), {}, [], "", ''
  -- Integrates with nvim-cmp for completion support

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" }, -- remove if you're not using cmp
    config = function()
      local autopairs = require("nvim-autopairs")

      autopairs.setup({
        check_ts = true,                      -- enable Treesitter awareness
        ts_config = {
          lua = { "string" },                 -- don't add pairs inside strings in Lua
          javascript = { "template_string" }, -- same for JS template strings
          java = false,                       -- disable Treesitter check for Java
        },
        disable_filetype = { "TelescopePrompt", "spectre_panel" },
        fast_wrap = {
          map = "<M-e>", -- Alt+e to fast-wrap
          chars = { "{", "[", "(", '"', "'" },
          pattern = string.gsub([[ [%'%"%)%>%]%)%}%,] ]], "%s+", ""),
          offset = 0,
          end_key = "$",
          keys = "qwertyuiopzxcvbnmasdfghjkl",
          check_comma = true,
          highlight = "Search",
          highlight_grey = "Comment",
        },
      })

      -- integrate with nvim-cmp if available
      local cmp_status_ok, cmp = pcall(require, "cmp")
      if cmp_status_ok then
        local cmp_autopairs = require("nvim-autopairs.completion.cmp")
        cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
      end
    end,
  },
}
