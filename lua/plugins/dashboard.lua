-- .config/nvim/lua/plugins/dashboard.lua
return {
  "snacks.nvim",
  opts = {
    dashboard = {
      -- dashboard configuration
      preset = {
        keys = {
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          {
            icon = " ",
            key = "c",
            desc = "Config",
            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
          },
          { icon = " ", key = "s", desc = "Restore Session", section = "session" },
          -- { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy", enabled = package.loaded.lazy ~= nil },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
        --         header = [[
        --  ,,,,,,
        --   o#'9MMHb':'-,o,
        --   .oH":HH$' "' ' -*R&o,
        --    dMMM*""'`'      .oM"HM?.
        --  ,MMM'          "HLbd< ?&H\
        --  .:MH ."\          ` MM  MM&b
        --  . "*H    -        &MMMMMMMMMH:
        --  .    dboo        MMMMMMMMMMMM.
        --  .   dMMMMMMb      *MMMMMMMMMP.
        --  .    MMMMMMMP        *MMMMMP .
        --     `#MMMMM           MM6P ,
        -- '    `MMMP"           HM*`,
        -- '    :MM             .- ,
        -- '.   `#?..  .       ..'
        --  -.   .         .-
        --  ''-.oo,oo.-''
        --        ]],
        header = [[
_   _
(.)_(.)
_ (  ~̲~   ) _
/ \/`-----'\/ \
__\ ( (     ) ) /__
)   /\ \._./ /\   (
)_/ /|\   /|\ \_(
]],
      },
    },
    lazygit = {
      theme = {
        activeBorderColor = { fg = "#7be59b", bold = true },
        inactiveBorderColor = { fg = "#808080" },
        searchingActiveBorderColor = { fg = "#fab387", bold = true },
        optionsTextColor = { fg = "#b4befe" },
        selectedLineBgColor = { bg = "#444444", fg = "#e4e4e4" },
        selectedRangeBgColor = { bg = "#3a3a3a", fg = "#e4e4e4" },
        cherryPickedCommitBgColor = { bg = "#444444" },
        cherryPickedCommitFgColor = { fg = "#7be59b" },
        unstagedChangesColor = { fg = "#d75f5f" },
        defaultFgColor = { fg = "#e4e4e4" },
      },
    },
  },
}
