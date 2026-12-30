-- SP Night — Noite Paulista, for lualine.nvim
--
-- Generated from the SP Night palette — do not edit by hand.
-- https://github.com/sp-night/neovim
--
-- lualine's "auto" theme finds this file by the name of the colorscheme.

local panel, deep = "#1d1f2d", "#0f101a"
local fg, dim, muted = "#d3d7eb", "#9fa2b3", "#878a97"

-- The mode changes hue, not brightness, so it is legible at the edge of vision.
local function mode(colour)
  return {
    a = { fg = "#0f101a", bg = colour, gui = "bold" },
    b = { fg = fg, bg = panel },
    c = { fg = dim, bg = panel },
  }
end

return {
  normal = mode("#f2984a"),
  insert = mode("#89d093"),
  visual = mode("#7a9eea"),
  replace = mode("#ea7a76"),
  command = mode("#f5c66b"),
  terminal = mode("#89d093"),
  inactive = {
    a = { fg = muted, bg = deep },
    b = { fg = muted, bg = deep },
    c = { fg = muted, bg = deep },
  },
}
