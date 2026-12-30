-- SP Night — Garoa, for lualine.nvim
--
-- Generated from the SP Night palette — do not edit by hand.
-- https://github.com/sp-night/neovim
--
-- lualine's "auto" theme finds this file by the name of the colorscheme.

local panel, deep = "#1f2123", "#0d0f10"
local fg, dim, muted = "#d0d6df", "#9ca4af", "#838a95"

-- The mode changes hue, not brightness, so it is legible at the edge of vision.
local function mode(colour)
  return {
    a = { fg = "#0d0f10", bg = colour, gui = "bold" },
    b = { fg = fg, bg = panel },
    c = { fg = dim, bg = panel },
  }
end

return {
  normal = mode("#f3a562"),
  insert = mode("#98d4a3"),
  visual = mode("#829fdf"),
  replace = mode("#ea7f7f"),
  command = mode("#ebce8a"),
  terminal = mode("#98d4a3"),
  inactive = {
    a = { fg = muted, bg = deep },
    b = { fg = muted, bg = deep },
    c = { fg = muted, bg = deep },
  },
}
