-- ~/.config/nvim/lua/plugins/dashboard-colors.lua
return {
  "snacks.nvim",
  priority = 9000, -- Load before other configs
  opts = {
    dashboard = {
      preset = {
        header_hl = { fg = "#8fce5b" },
      },
    },
  },
}
