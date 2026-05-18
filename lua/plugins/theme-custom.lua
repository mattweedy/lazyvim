-- ~/.config/nvim/lua/plugins/theme-custom.lua
return {
  {
    "exb/minimo",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("minimo")

      local custom_colors = {
        -- Greens
        minimo_green = "#8fce5b",
        function_green = "#7be59b",
        new_green = "#a6e3a1",
        dark_green = "#8dd3a5",
        vivid_green = "#32ff77",
        complementary_green = "#5ace60",
        self_green = "#6cff8a",

        -- Accents
        rosewater = "#f5e0dc",
        lavender = "#b4befe",
        peach = "#fab387",
        waffle = "#e5b567",
        red = "#f38ba8",

        -- Neutrals
        bg_dark = "#080808",
        fg_light = "#e4e4e4",
        gray_dim = "#a8a8a8",
        gray_mid = "#808080",
        gray_soft = "#626262",
        gray_border = "#444444",
        gray_indent = "#303030",
        white = "#ffffff",
      }

      vim.schedule(function()
        ---------------------------------------------------------------------
        -- Functions
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "Function", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "@function", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "@function.call.python", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "@function.builtin.python", { fg = custom_colors.function_green })

        ---------------------------------------------------------------------
        -- Constructors
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "@constructor.python", { fg = custom_colors.peach })

        ---------------------------------------------------------------------
        -- Types / Classes / Exceptions
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "Type", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "pythonClass", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type.python", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type.builtin", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@exception.python", { fg = custom_colors.waffle })

        ---------------------------------------------------------------------
        -- Builtin Variables (self, cls)
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "pythonSelf", { fg = custom_colors.self_green })
        vim.api.nvim_set_hl(0, "@variable.builtin.python", { fg = custom_colors.self_green })

        ---------------------------------------------------------------------
        -- Object Properties / Members
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "@variable.member.python", { fg = custom_colors.new_green })
        vim.api.nvim_set_hl(0, "@property", { fg = custom_colors.new_green })
        vim.api.nvim_set_hl(0, "@field", { fg = custom_colors.new_green })

        ---------------------------------------------------------------------
        -- Parameters
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "@variable.parameter", { fg = custom_colors.complementary_green })
        vim.api.nvim_set_hl(0, "@variable.parameter.python", { fg = custom_colors.complementary_green })

        ---------------------------------------------------------------------
        -- Keywords / Statements / Operators
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "Statement", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "Keyword", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.python", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.operator.python", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.return.python", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "Operator", { fg = custom_colors.waffle })

        ---------------------------------------------------------------------
        -- Snacks Picker
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "SnacksPicker", { bg = custom_colors.bg_dark })
        vim.api.nvim_set_hl(0, "SnacksPickerBorder", { fg = custom_colors.gray_border })

        vim.api.nvim_set_hl(0, "SnacksPickerMatch", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "SnacksPickerSearch", { link = "Search" })
        vim.api.nvim_set_hl(0, "SnacksPickerPrompt", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "SnacksPickerInputSearch", { fg = custom_colors.peach })
        vim.api.nvim_set_hl(0, "SnacksPickerSpecial", { fg = custom_colors.peach })
        vim.api.nvim_set_hl(0, "SnacksPickerLabel", { fg = custom_colors.rosewater })
        vim.api.nvim_set_hl(0, "SnacksPickerSpinner", { fg = custom_colors.function_green })

        vim.api.nvim_set_hl(0, "SnacksPickerFile", { fg = custom_colors.fg_light })
        vim.api.nvim_set_hl(0, "SnacksPickerDir", { fg = custom_colors.waffle })

        vim.api.nvim_set_hl(0, "SnacksPickerRow", { fg = custom_colors.new_green })
        vim.api.nvim_set_hl(0, "SnacksPickerCol", { fg = custom_colors.gray_mid })
        vim.api.nvim_set_hl(0, "SnacksPickerIdx", { fg = custom_colors.gray_mid })

        vim.api.nvim_set_hl(0, "SnacksPickerComment", { fg = custom_colors.gray_soft })
        vim.api.nvim_set_hl(0, "SnacksPickerTotals", { fg = custom_colors.gray_soft })
        vim.api.nvim_set_hl(0, "SnacksPickerDimmed", { fg = custom_colors.gray_mid })
        vim.api.nvim_set_hl(0, "SnacksPickerDelim", { fg = custom_colors.gray_mid })
        vim.api.nvim_set_hl(0, "SnacksPickerIndent", { fg = custom_colors.gray_indent })

        vim.api.nvim_set_hl(0, "SnacksPickerBold", { bold = true })
        vim.api.nvim_set_hl(0, "SnacksPickerItalic", { italic = true })

        vim.api.nvim_set_hl(0, "SnacksPickerSelected", {
          fg = custom_colors.function_green,
          bg = custom_colors.white,
        })

        vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", {
          bg = custom_colors.minimo_green,
          fg = custom_colors.white,
        })

        vim.api.nvim_set_hl(0, "SnacksPickerListCursor", {
          bg = custom_colors.minimo_green,
          fg = custom_colors.white,
        })

        vim.api.nvim_set_hl(0, "SnacksPickerCursor", {
          fg = custom_colors.bg_dark,
          bg = custom_colors.minimo_green,
        })

        vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = custom_colors.minimo_green })
        ---------------------------------------------------------------------
        -- Cursor / Visual
        ---------------------------------------------------------------------
        vim.opt.guicursor = "n-v-c:block,i-ci-ve:ver25,r-cr-o:hor20"

        vim.api.nvim_set_hl(0, "Cursor", {
          fg = custom_colors.bg_dark,
          bg = custom_colors.complementary_green,
          reverse = false,
        })

        vim.api.nvim_set_hl(0, "TermCursor", {
          fg = custom_colors.bg_dark,
          bg = custom_colors.minimo_green,
          reverse = false,
        })

        vim.api.nvim_set_hl(0, "VisualNOS", {
          bg = custom_colors.gray_border,
        })

        ---------------------------------------------------------------------
        -- Noice
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "NoiceCmdlinePopup", {
          fg = custom_colors.minimo_green,
        })

        vim.api.nvim_set_hl(0, "NoiceCmdlinePopupBorder", {
          fg = custom_colors.dark_green,
        })

        vim.api.nvim_set_hl(0, "NoiceCmdlineIcon", {
          fg = custom_colors.complementary_green,
        })

        ---------------------------------------------------------------------
        -- Live grep colors
        ---------------------------------------------------------------------
        -- Telescope live grep colors
        vim.api.nvim_set_hl(0, "TelescopeResultsLineNr", { fg = "#626262" }) -- Line numbers in results
        vim.api.nvim_set_hl(0, "TelescopeResultsIdentifier", { fg = custom_colors.lavender }) -- File names
        vim.api.nvim_set_hl(0, "TelescopeResultsNumber", { fg = custom_colors.peach }) -- Line numbers in grep results
        vim.api.nvim_set_hl(0, "TelescopeResultsClass", { fg = "#e5b567" }) -- Class names in results
        vim.api.nvim_set_hl(0, "TelescopeResultsVariable", { fg = "#56b6c2" }) -- Variables in results
        vim.api.nvim_set_hl(0, "TelescopeResultsConstant", { fg = custom_colors.function_green }) -- Constants/numbers

        -- Match highlighting (the actual search terms)
        vim.api.nvim_set_hl(0, "TelescopeResultsMatch", { fg = custom_colors.peach, bold = true }) -- Current match
        vim.api.nvim_set_hl(0, "TelescopeMatching", { fg = custom_colors.minimo_green }) -- Matching text
        vim.api.nvim_set_hl(0, "TelescopeResultsDiffChange", { fg = "#e5b567" }) -- Changed lines

        -- Selection and cursor
        vim.api.nvim_set_hl(0, "TelescopeSelection", { fg = "#e4e4e4", bg = "#444444" }) -- Selected line
        vim.api.nvim_set_hl(0, "TelescopeSelectionCaret", { fg = custom_colors.function_green }) -- > indicator

        -- Preview window
        vim.api.nvim_set_hl(0, "TelescopePreviewLine", { bg = "#444444" }) -- Line highlight in preview
        vim.api.nvim_set_hl(0, "TelescopePreviewMatch", { fg = "#080808", bg = custom_colors.complementary_green }) -- Match in preview

        -- Prompt and border
        vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = custom_colors.lavender }) -- Border around prompt
        vim.api.nvim_set_hl(0, "TelescopeResultsBorder", { fg = custom_colors.function_green }) -- Border around results
        vim.api.nvim_set_hl(0, "TelescopePreviewBorder", { fg = custom_colors.complementary_green }) -- Border around preview

        -- Title
        vim.api.nvim_set_hl(0, "TelescopePromptTitle", { fg = custom_colors.lavender, bg = "#080808" }) -- "Find Files" title
        vim.api.nvim_set_hl(0, "TelescopeResultsTitle", { fg = custom_colors.function_green, bg = "#080808" }) -- Results title
        vim.api.nvim_set_hl(0, "TelescopePreviewTitle", { fg = custom_colors.complementary_green, bg = "#080808" }) -- Preview title

        -- The current directory/prompt text
        vim.api.nvim_set_hl(0, "TelescopePromptPrefix", { fg = custom_colors.peach })

        ---------------------------------------------------------------------
        -- Which-Key
        ---------------------------------------------------------------------
        vim.api.nvim_set_hl(0, "WhichKey", { fg = custom_colors.vivid_green }) -- The key itself (e.g., "f", "g")
        vim.api.nvim_set_hl(0, "WhichKeyDesc", { fg = "#e4e4e4" }) -- The description text
        vim.api.nvim_set_hl(0, "WhichKeyGroup", { fg = custom_colors.minimo_green }) -- Group names/titles
        vim.api.nvim_set_hl(0, "WhichKeySeparator", { fg = "#626262" }) -- The "→" separator
        vim.api.nvim_set_hl(0, "WhichKeyBorder", { fg = custom_colors.minimo_green }) -- Border around the menu
        vim.api.nvim_set_hl(0, "WhichKeyValue", { fg = custom_colors.peach }) -- Values (like counts)
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "#080808" })

        ---------------------------------------------------------------------
        -- Optional Python fallback
        ---------------------------------------------------------------------
        pcall(function()
          vim.api.nvim_set_hl(0, "pythonFunction", {
            fg = custom_colors.function_green,
          })
        end)
      end)
    end,
  },
  {
    "folke/snacks.nvim",
  },
}
