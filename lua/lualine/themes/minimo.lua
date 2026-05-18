local colors = {
  -- greens
  minimo_green = "#8fce5b",
  function_green = "#7be59b",
  new_green = "#a6e3a1",
  dark_green = "#8dd3a5",
  vivid_green = "#32ff77",
  complementary_green = "#5ace60",
  self_green = "#6cff8a",

  -- accents
  rosewater = "#f5e0dc",
  lavender = "#b4befe",
  peach = "#fab387",
  waffle = "#e5b567",
  red = "#f38ba8",

  -- neutrals
  bg_dark = "#080808",
  fg_light = "#e4e4e4",
  gray_dim = "#a8a8a8",
  gray_mid = "#808080",
  gray_soft = "#626262",
  gray_border = "#444444",
  gray_indent = "#303030",
  white = "#ffffff",
}

local minimo = {}

minimo.normal = {
  a = { fg = colors.bg_dark, bg = colors.minimo_green, gui = "bold" },
  b = { fg = colors.fg_light, bg = colors.gray_indent },
  c = { fg = colors.gray_dim, bg = colors.bg_dark },
}

minimo.insert = {
  a = { fg = colors.bg_dark, bg = colors.function_green, gui = "bold" },
  b = { fg = colors.fg_light, bg = colors.gray_indent },
  c = { fg = colors.gray_dim, bg = colors.bg_dark },
}

minimo.visual = {
  a = { fg = colors.bg_dark, bg = colors.lavender, gui = "bold" },
  b = { fg = colors.fg_light, bg = colors.gray_indent },
  c = { fg = colors.gray_dim, bg = colors.bg_dark },
}

minimo.replace = {
  a = { fg = colors.bg_dark, bg = colors.peach, gui = "bold" },
  b = { fg = colors.fg_light, bg = colors.gray_indent },
  c = { fg = colors.gray_dim, bg = colors.bg_dark },
}

minimo.command = {
  a = { fg = colors.bg_dark, bg = colors.waffle, gui = "bold" },
  b = { fg = colors.fg_light, bg = colors.gray_indent },
  c = { fg = colors.gray_dim, bg = colors.bg_dark },
}

minimo.inactive = {
  a = { fg = colors.gray_soft, bg = colors.bg_dark, gui = "bold" },
  b = { fg = colors.gray_soft, bg = colors.bg_dark },
  c = { fg = colors.gray_soft, bg = colors.bg_dark },
}

return minimo
