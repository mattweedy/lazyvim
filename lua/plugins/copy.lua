-- ~/.config/nvim/lua/plugins/theme-custom.lua
return {
  {
    "exb/minimo",
    lazy = false,
    priority = 1000,
    config = function()
      -- Load the original Minimo theme
      vim.cmd.colorscheme("minimo")

      -- Apply custom overrides AFTER the theme loads
      local custom_colors = {
        minimo_green = "#8fce5b",
        function_green = "#7be59b",
        rosewater = "#f5e0dc",
        lavender = "#b4befe",
        peach = "#fab387",
        red = "#f38ba8",
        new_green = "#a6e3a1",
        dark_green = "#8dd3a5",
        vivid_green = "#32ff77",
        dimmed = "#a8a8a8",
        self = "#808080",
        complementary_green = "#5ace60",
        _green = "#6cff8a",
        waffle = "#e5b567", -- warm yellow/orange
      }

      -- Use vim.schedule to ensure the theme is fully loaded
      vim.schedule(function()
        -- Function names (minutes_until, __init__, etc.)
        vim.api.nvim_set_hl(0, "Function", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "@function", { fg = custom_colors.function_green })
        vim.api.nvim_set_hl(0, "@function.call.python", { fg = custom_colors.function_green })

        -- Built-in functions (print, len, etc.) - NEW
        vim.api.nvim_set_hl(0, "@function.builtin.python", { fg = custom_colors.function_green })

        -- Constructor calls (Arrival() when creating instances) - NEW
        vim.api.nvim_set_hl(0, "@constructor.python", { fg = custom_colors.peach })

        -- Class names (Arrival in class definition)
        vim.api.nvim_set_hl(0, "Type", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "pythonClass", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type.python", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "@type.builtin", { fg = custom_colors.waffle })

        vim.api.nvim_set_hl(0, "Type", { fg = custom_colors.waffle })
        vim.api.nvim_set_hl(0, "pythonClass", { fg = custom_colors.waffle })

        vim.api.nvim_set_hl(0, "pythonSelf", { fg = custom_colors.test_green })
        vim.api.nvim_set_hl(0, "@variable.builtin.python", { fg = custom_colors.test_green }) -- self, cls

        vim.api.nvim_set_hl(0, "Operator", { fg = custom_colors.waffle })

        -- Object attributes (arrival.route, arrival.headsign) - Treesitter groups
        vim.api.nvim_set_hl(0, "@variable.member.python", { fg = custom_colors.new_green }) -- Specific Python member variables
        vim.api.nvim_set_hl(0, "@property", { fg = custom_colors.new_green }) -- Properties in any language
        vim.api.nvim_set_hl(0, "@field", { fg = custom_colors.new_green }) -- Fields in any language

        -- Keywords (class, def, return, in, for)
        vim.api.nvim_set_hl(0, "Statement", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "Keyword", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.python", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.operator.python", { fg = custom_colors.lavender })
        vim.api.nvim_set_hl(0, "@keyword.return.python", { fg = custom_colors.lavender })

        -- Exception types in except clauses (ValueError, TypeError)
        vim.api.nvim_set_hl(0, "@type.builtin.python", { fg = custom_colors.waffle }) -- Same as class names
        vim.api.nvim_set_hl(0, "@type.python", { fg = custom_colors.waffle }) -- General types
        vim.api.nvim_set_hl(0, "@type.builtin", { fg = custom_colors.waffle }) -- Built-in types in any language
        vim.api.nvim_set_hl(0, "@exception.python", { fg = custom_colors.waffle }) -- Exception-specific

        -- Parameters in function calls (indent=2, route=item["route"])
        vim.api.nvim_set_hl(0, "@variable.parameter.python", { fg = custom_colors.complementary_green }) -- #f5e0dc
        vim.api.nvim_set_hl(0, "@variable.parameter", { fg = custom_colors.complementary_green })

        -- Snacks Picker colors
        vim.api.nvim_set_hl(0, "SnacksPickerMatch", { fg = custom_colors.function_green }) -- Matching text in results
        vim.api.nvim_set_hl(0, "SnacksPickerSearch", { link = "Search" }) -- Search pattern
        vim.api.nvim_set_hl(0, "SnacksPickerPrompt", { fg = custom_colors.lavender }) -- Prompt text
        vim.api.nvim_set_hl(0, "SnacksPickerInputSearch", { fg = custom_colors.peach }) -- Search input
        vim.api.nvim_set_hl(0, "SnacksPickerSpecial", { fg = custom_colors.peach }) -- Special items
        vim.api.nvim_set_hl(0, "SnacksPickerLabel", { fg = custom_colors.rosewater }) -- Labels
        vim.api.nvim_set_hl(0, "SnacksPickerTotals", { fg = "#626262" }) -- Total count text
        vim.api.nvim_set_hl(0, "SnacksPickerFile", { fg = "#e4e4e4" }) -- Filenames
        vim.api.nvim_set_hl(0, "SnacksPickerDir", { fg = custom_colors.waffle }) -- Directories
        vim.api.nvim_set_hl(0, "SnacksPickerDimmed", { fg = "#808080" }) -- Dimmed text
        vim.api.nvim_set_hl(0, "SnacksPickerRow", { fg = custom_colors.new_green }) -- Row numbers
        vim.api.nvim_set_hl(0, "SnacksPickerCol", { fg = "#808080" }) -- Column numbers
        vim.api.nvim_set_hl(0, "SnacksPickerComment", { fg = "#626262" }) -- Comments
        vim.api.nvim_set_hl(0, "SnacksPickerDelim", { fg = "#808080" }) -- Delimiters
        vim.api.nvim_set_hl(0, "SnacksPickerSpinner", { fg = custom_colors.function_green }) -- Loading spinner
        vim.api.nvim_set_hl(0, "SnacksPickerSelected", { fg = custom_colors.function_green }) -- Selected items
        vim.api.nvim_set_hl(0, "SnacksPickerIdx", { fg = "#808080" }) -- Index numbers
        vim.api.nvim_set_hl(0, "SnacksPickerBold", { bold = true }) -- Bold text
        vim.api.nvim_set_hl(0, "SnacksPickerIndent", { fg = "#303030" }) -- Indentation
        vim.api.nvim_set_hl(0, "SnacksPickerItalic", { italic = true }) -- Italic text
        vim.api.nvim_set_hl(0, "SnacksPickerListCursorLine", { bg = custom_colors.minimo_green, fg = "#ffffff" })
        vim.api.nvim_set_hl(0, "SnacksPickerListCursor", { bg = custom_colors.minimo_green, fg = "#ffffff" })
        vim.api.nvim_set_hl(0, "SnacksPicker", { bg = "#080808" }) -- Match theme background
        vim.api.nvim_set_hl(0, "SnacksPickerBorder", { fg = "#444444" }) -- test_green border
        vim.api.nvim_set_hl(0, "SnacksPickerCursor", { fg = "#080808", bg = custom_colors.minimo_green })
        vim.api.nvim_set_hl(0, "SnacksPickerSelected", { bg = "#ffffff", fg = custom_colors.function_green })

        -- Mouse click highlight (temporary when you click)
        vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#444444" }) -- "NOS" stands for "No Selection"
        vim.api.nvim_set_hl(0, "Cursor", {
          fg = "#080808",
          bg = custom_colors.minimo_green,
        })

        -- Optional: Also override specific Python function group if it exists
        pcall(function()
          vim.api.nvim_set_hl(0, "pythonFunction", { fg = custom_colors.function_green })
        end)
      end)
    end,
  },
}
