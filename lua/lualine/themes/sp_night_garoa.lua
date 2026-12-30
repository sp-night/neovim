-- SP Night — Garoa, for lualine.nvim
--
-- Generated from the SP Night palette — do not edit by hand.
-- https://github.com/sp-night/neovim
--
-- lualine's "auto" theme finds this file by the name of the colorscheme.

local panel, deep = "#26282a", "#151719"
local fg, dim, muted = "#c7cdd6", "#8d949f", "#767d88"

-- The mode changes hue, not brightness, so it is legible at the edge of vision.
local function mode(colour)
  return {
    a = { fg = "#151719", bg = colour, gui = "bold" },
    b = { fg = fg, bg = panel },
    c = { fg = dim, bg = panel },
  }
end

return {
  normal = mode("#e3a068"),
  insert = mode("#9acaa2"),
  visual = mode("#7993cb"),
  replace = mode("#d87676"),
  command = mode("#e7cb8a"),
  terminal = mode("#9acaa2"),
  inactive = {
    a = { fg = muted, bg = deep },
    b = { fg = muted, bg = deep },
    c = { fg = muted, bg = deep },
  },
}
