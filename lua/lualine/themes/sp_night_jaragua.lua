-- SP Night — Pico do Jaraguá, for lualine.nvim
--
-- Generated from the SP Night palette — do not edit by hand.
-- https://github.com/sp-night/neovim
--
-- lualine's "auto" theme finds this file by the name of the colorscheme.

local panel, deep = "#151a17", "#050806"
local fg, dim, muted = "#d3dad5", "#9ca19d", "#838784"

-- The mode changes hue, not brightness, so it is legible at the edge of vision.
local function mode(colour)
  return {
    a = { fg = "#050806", bg = colour, gui = "bold" },
    b = { fg = fg, bg = panel },
    c = { fg = dim, bg = panel },
  }
end

return {
  normal = mode("#f2984a"),
  insert = mode("#79d488"),
  visual = mode("#789dea"),
  replace = mode("#ea7774"),
  command = mode("#f5c66b"),
  terminal = mode("#79d488"),
  inactive = {
    a = { fg = muted, bg = deep },
    b = { fg = muted, bg = deep },
    c = { fg = muted, bg = deep },
  },
}
