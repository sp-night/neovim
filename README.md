<p align="center">
  <a href="https://sp-night.github.io">
    <img src="https://raw.githubusercontent.com/sp-night/sp-night.github.io/main/public/logo-noite.svg" width="120" alt="SP Night — the Pico do Jaraguá at dusk, aviation beacon lit, the city's lights at the foot of the range">
  </a>
</p>

<h1 align="center">SP Night for <a href="https://neovim.io/">Neovim</a></h1>

<p align="center">
  <strong>The sodium lamp turns the whole city this colour.</strong><br>
  A dark colour scheme with São Paulo as its reference — the sodium street lamp,<br>
  exposed concrete, the free span of the MASP, the drizzle before the rain.
</p>

<p align="center">
  <a href="https://sp-night.github.io"><strong>sp-night.github.io</strong></a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/palette">palette</a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/spec">spec</a>
  &nbsp;·&nbsp;
  <a href="https://sp-night.github.io/ports">ports</a>
</p>

---

## The flavours

All three are dark, by decision. The previews below are synthetic — drawn from the
palette itself, so they can never drift from what you install.

### Noite Paulista — `sp_night_noite.lua`

The city at 3am. Blue-violet dark, the sodium lamp burning warm on top.

![Neovim themed with SP Night Noite Paulista](assets/preview-noite.svg)

### Garoa — `sp_night_garoa.lua`

The same window, seen through the drizzle. Flat grey — the garoa does not cool
the city down, it washes it out.

![Neovim themed with SP Night Garoa](assets/preview-garoa.svg)

### Pico do Jaraguá — `sp_night_jaragua.lua`

The same night, seen from the city's highest point. Near-black surfaces, with
the forest left to the accents — and the red-and-white tower lit at the summit.

![Neovim themed with SP Night Pico do Jaraguá](assets/preview-jaragua.svg)

## Install

The repository is a plugin, so any plugin manager installs it. With
[lazy.nvim](https://github.com/folke/lazy.nvim):

```lua
{
  "sp-night/neovim",
  name = "sp-night",
  lazy = false,
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("sp_night_noite")
  end,
}
```

With LazyVim, let it pick the colorscheme:

```lua
return {
  { "sp-night/neovim", name = "sp-night", lazy = false, priority = 1000 },
  { "LazyVim/LazyVim", opts = { colorscheme = "sp_night_noite" } },
}
```

With the `vim.pack` built into Neovim 0.12:

```lua
vim.pack.add({ { src = "https://github.com/sp-night/neovim", name = "sp-night" } })
vim.cmd.colorscheme("sp_night_noite")
```

No plugin manager? Each flavour is one self-contained file:

```sh
mkdir -p ~/.config/nvim/colors
curl -Lo ~/.config/nvim/colors/sp_night_noite.lua \
  https://raw.githubusercontent.com/sp-night/neovim/main/colors/sp_night_noite.lua
```

lualine follows on its own while its `theme` is `"auto"`, which is the
default. The single file does not include that part.

> [!TIP]
> To change one group, set it after the colorscheme:
> `vim.api.nvim_set_hl(0, "Comment", { italic = false, fg = "#808080" })`,
> inside a `ColorScheme` autocommand if you switch flavours.

## What gets themed

| highlight group | Role | Meaning |
|---|---|---|
| `Normal` / `NormalFloat` | `ui.bg` / `ui.float` | the buffer is *laje*, and anything floating drops into the *vão* |
| `CursorLine` / `Visual` | `ui.line` / `ui.selection` | concrete under the line, *vidro* under the selection |
| `Search` / `CurSearch` | `ui.match` on `ui.match_bg` / `ui.accent` | every hit in *táxi*, the one you are on in *sódio* |
| `LineNr` / `CursorLineNr` | `ui.fg_muted` / `ui.fg` | the gutter recedes, the line you are on does not |
| `@keyword` / `@function` / `@type` / `@string` | `syntax.*` | the same accents every SP Night port gives these |
| `@lsp.type.*` | `syntax.*` | the server only repaints what treesitter could not know |
| `DiagnosticUnderline*` | `diagnostic.*` | undercurled, so the code under an error keeps its colours |
| `LspInlayHint` / `BlinkCmpGhostText` | `ui.fg_muted` | what you did not type stays quieter than what you did |
| `DiffAdd` / `DiffChange` / `DiffDelete` | `git.added_bg` / `git.modified_bg` / `git.removed_bg` | the lawn, the crosswalk and the brick, each measured against every colour of code |
| `DiffText` / `GitSigns*Inline` | `git.added_word` / `git.modified_word` / `git.removed_word` | the words that changed inside the line, one step stronger |
| `LspKind*` | `syntax.*` | an icon in the completion menu matches the word in the code |
| lualine's mode | `ui.cursor` / `diagnostic.ok` / `ui.accent_alt` | normal, insert and visual change hue, not brightness |

No hex in this repo was picked by hand. Every value comes from the
[SP Night palette](https://sp-night.github.io/palette) through its role layer,
both published as data:
[`palette.json`](https://sp-night.github.io/palette.json) and
[`roles.json`](https://sp-night.github.io/roles.json). The contrast floors those
colours have to clear are [written down in the spec](https://sp-night.github.io/spec)
and enforced in CI.

## The mapping

[`neovim.lua.tmpl`](neovim.lua.tmpl) is the full record of which highlight group means which
role — the table above in complete form. The files in
[`themes/`](themes) are what it resolves to, one per flavour.

You never need it to use the theme: the shipped files are plain text and final.
It is here so the mapping survives, and so a retuned palette can be rolled
through this port without anyone re-deciding what the language server has to say.

## License

[MIT](LICENSE)
