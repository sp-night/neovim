-- SP Night — Pico do Jaraguá
-- A mesma noite, vista do ponto mais alto da cidade. O escuro do noite girado para o verde da mata fechada — e a torre vermelha e branca acesa no topo.
--
-- Generated from the SP Night palette — do not edit by hand.
-- https://github.com/sp-night/neovim
--
-- install: ~/.config/nvim/colors/sp_night_jaragua.lua
-- enable:  vim.cmd.colorscheme("sp_night_jaragua")

vim.cmd.highlight("clear")
vim.o.background = "dark"
vim.g.colors_name = "sp_night_jaragua"

-- ── The palette, by role ────────────────────────────────────────────────────

local ui = {
  bg = "#0c100d",
  bg_deep = "#050806",
  panel = "#151a17",
  float = "#050806",
  line = "#151a17",
  selection = "#202622",
  border = "#323733",
  fg_bright = "#e7eee9",
  fg = "#d3dad5",
  fg_dim = "#9ca19d",
  fg_muted = "#838784",
  cursor = "#f2984a",
  accent = "#f2984a",
  accent_alt = "#789dea",
  link = "#789dea",
  match = "#f5c66b",
  on_accent = "#050806",
}

local syntax = {
  keyword = "#789dea",
  conditional = "#789dea",
  loop = "#789dea",
  operator = "#60bfb8",
  func = "#60bfb8",
  method = "#60bfb8",
  constructor = "#60bfb8",
  type = "#b99eea",
  namespace = "#b99eea",
  macro = "#05b89e",
  parameter = "#05b89e",
  constant = "#f2984a",
  number = "#f2984a",
  boolean = "#f2984a",
  builtin = "#f5c66b",
  attribute = "#f5c66b",
  string = "#79d488",
  character = "#79d488",
  escape = "#05b89e",
  variable = "#d3dad5",
  property = "#d3dad5",
  field = "#d3dad5",
  punctuation = "#9ca19d",
  comment = "#9ca19d",
  tag = "#ea7774",
  deprecated = "#838784",
}

local diag = {
  error = "#ea7774",
  warn = "#f5c66b",
  info = "#789dea",
  hint = "#60bfb8",
  ok = "#79d488",
}

local git = {
  added = "#79d488",
  modified = "#f5c66b",
  removed = "#ea7774",
  renamed = "#f5c66b",
  staged = "#79d488",
  untracked = "#838784",
  conflict = "#ea7774",
}

-- A changed line keeps its syntax colours, so these sit behind code. They are
-- palette colours and not mixes made here, because `spn check` measures every
-- text colour against them.
local wash = {
  added = "#0f2011",
  modified = "#231906",
  removed = "#2a1413",
  added_word = "#16371c",
  modified_word = "#402d02",
  removed_word = "#4d2423",
  match = "#402d02",
}

local groups = {
  -- ── The surface ───────────────────────────────────────────────────────────

  Normal = { fg = ui.fg, bg = ui.bg },
  NormalNC = { link = "Normal" },
  -- Anything floating drops to the *vão*, the deepest surface, so it separates
  -- from the buffer by depth and not by a border alone.
  NormalFloat = { fg = ui.fg, bg = ui.float },
  FloatBorder = { fg = ui.border, bg = ui.float },
  FloatTitle = { fg = ui.accent, bg = ui.float, bold = true },
  FloatFooter = { fg = ui.fg_dim, bg = ui.float },
  FloatShadow = { bg = ui.bg_deep, blend = 80 },
  FloatShadowThrough = { bg = ui.bg_deep, blend = 100 },
  WinSeparator = { fg = ui.border },
  EndOfBuffer = { fg = ui.bg },
  NonText = { fg = ui.border },
  Whitespace = { fg = ui.border },
  SpecialKey = { fg = ui.fg_muted },
  Conceal = { fg = ui.fg_muted },
  Directory = { fg = ui.accent_alt },
  Title = { fg = ui.accent, bold = true },

  Cursor = { fg = ui.on_accent, bg = ui.cursor },
  lCursor = { link = "Cursor" },
  CursorIM = { link = "Cursor" },
  TermCursor = { link = "Cursor" },

  -- The gutter is read past, not at. Only the current line comes back up.
  LineNr = { fg = ui.fg_muted },
  CursorLineNr = { fg = ui.fg, bold = true },
  CursorLine = { bg = ui.line },
  CursorColumn = { bg = ui.line },
  ColorColumn = { bg = ui.line },
  SignColumn = { fg = ui.fg_muted },
  FoldColumn = { fg = ui.fg_muted },
  Folded = { fg = ui.fg_dim, bg = ui.panel },

  Visual = { bg = ui.selection },
  VisualNOS = { link = "Visual" },
  -- Every hit in *táxi*, the one you are on in *sódio*. A hit is light on a wash
  -- and not dark on solid: Visual replaces the background and keeps the text, so
  -- dark text would vanish inside a selection. The current one is solid, and
  -- reversed for the same reason: Visual then lands on its text.
  Search = { fg = ui.match, bg = wash.match },
  CurSearch = { fg = ui.accent, bg = ui.on_accent, reverse = true },
  IncSearch = { link = "CurSearch" },
  Substitute = { fg = ui.on_accent, bg = diag.error },
  MatchParen = { fg = ui.match, bold = true },
  QuickFixLine = { bg = ui.selection, bold = true },
  SnippetTabstop = { bg = ui.selection },
  SnippetTabstopActive = { bg = ui.selection, bold = true },

  StatusLine = { fg = ui.fg, bg = ui.panel },
  StatusLineNC = { fg = ui.fg_muted, bg = ui.bg_deep },
  StatusLineTerm = { link = "StatusLine" },
  StatusLineTermNC = { link = "StatusLineNC" },
  WinBar = { fg = ui.fg_dim },
  WinBarNC = { fg = ui.fg_muted },
  TabLine = { fg = ui.fg_muted, bg = ui.bg_deep },
  TabLineFill = { bg = ui.bg_deep },
  TabLineSel = { fg = ui.fg, bg = ui.panel, bold = true },

  Pmenu = { fg = ui.fg, bg = ui.float },
  PmenuSel = { fg = ui.fg_bright, bg = ui.selection, bold = true },
  PmenuMatch = { fg = ui.match },
  PmenuMatchSel = { fg = ui.match, bold = true },
  PmenuKind = { fg = ui.fg_dim, bg = ui.float },
  PmenuKindSel = { fg = ui.fg_dim, bg = ui.selection },
  PmenuExtra = { fg = ui.fg_muted, bg = ui.float },
  PmenuExtraSel = { fg = ui.fg_dim, bg = ui.selection },
  PmenuSbar = { bg = ui.panel },
  PmenuThumb = { bg = ui.border },
  PmenuBorder = { link = "FloatBorder" },
  WildMenu = { link = "PmenuSel" },
  ComplMatchIns = { fg = ui.fg_dim },
  ComplHint = { fg = ui.fg_muted },
  ComplHintMore = { fg = ui.fg_dim },

  MsgArea = { fg = ui.fg },
  MsgSeparator = { fg = ui.border },
  ModeMsg = { fg = ui.fg, bold = true },
  MoreMsg = { fg = diag.ok },
  Question = { fg = ui.accent_alt },
  ErrorMsg = { fg = diag.error },
  WarningMsg = { fg = diag.warn },
  OkMsg = { fg = diag.ok },
  StderrMsg = { fg = diag.error },
  StdoutMsg = { fg = ui.fg },

  SpellBad = { undercurl = true, sp = diag.error },
  SpellCap = { undercurl = true, sp = diag.warn },
  SpellLocal = { undercurl = true, sp = diag.info },
  SpellRare = { undercurl = true, sp = diag.hint },

  RedrawDebugNormal = { reverse = true },
  RedrawDebugClear = { fg = ui.on_accent, bg = diag.warn },
  RedrawDebugComposed = { fg = ui.on_accent, bg = diag.ok },
  RedrawDebugRecompose = { fg = ui.on_accent, bg = diag.error },

  -- ── Syntax ────────────────────────────────────────────────────────────────
  --
  -- The groups every language falls back to. Treesitter's captures below refine
  -- them, and a plugin that links to one of these lands on the right role.

  Comment = { fg = syntax.comment, italic = true },
  Constant = { fg = syntax.constant },
  String = { fg = syntax.string },
  Character = { fg = syntax.character },
  Number = { fg = syntax.number },
  Boolean = { fg = syntax.boolean },
  Float = { fg = syntax.number },
  Identifier = { fg = syntax.variable },
  Function = { fg = syntax.func },
  Statement = { fg = syntax.keyword },
  Conditional = { fg = syntax.conditional },
  Repeat = { fg = syntax.loop },
  Label = { fg = syntax.attribute },
  Operator = { fg = syntax.operator },
  Keyword = { fg = syntax.keyword },
  Exception = { fg = syntax.keyword },
  PreProc = { fg = syntax.macro },
  Include = { fg = syntax.keyword },
  Define = { fg = syntax.macro },
  Macro = { fg = syntax.macro },
  PreCondit = { fg = syntax.macro },
  Type = { fg = syntax.type },
  StorageClass = { fg = syntax.keyword },
  Structure = { fg = syntax.keyword },
  Typedef = { fg = syntax.type },
  Special = { fg = syntax.escape },
  SpecialChar = { fg = syntax.escape },
  Tag = { fg = syntax.tag },
  Delimiter = { fg = syntax.punctuation },
  SpecialComment = { fg = syntax.comment, bold = true },
  Debug = { fg = diag.warn },
  Underlined = { fg = ui.link, underline = true },
  Ignore = { fg = ui.fg_muted },
  Error = { fg = diag.error },
  Todo = { fg = ui.accent, bold = true },
  Added = { fg = git.added },
  Changed = { fg = git.modified },
  Removed = { fg = git.removed },

  ["@variable"] = { fg = syntax.variable },
  ["@variable.builtin"] = { fg = syntax.builtin },
  ["@variable.parameter"] = { fg = syntax.parameter },
  ["@variable.parameter.builtin"] = { fg = syntax.builtin },
  ["@variable.member"] = { fg = syntax.field },
  ["@property"] = { fg = syntax.property },

  ["@constant"] = { fg = syntax.constant },
  ["@constant.builtin"] = { fg = syntax.constant },
  ["@constant.macro"] = { fg = syntax.macro },
  ["@number"] = { fg = syntax.number },
  ["@number.float"] = { fg = syntax.number },
  ["@boolean"] = { fg = syntax.boolean },

  ["@module"] = { fg = syntax.namespace },
  ["@module.builtin"] = { fg = syntax.namespace },
  ["@label"] = { fg = syntax.attribute },
  ["@type"] = { fg = syntax.type },
  ["@type.builtin"] = { fg = syntax.builtin },
  ["@type.definition"] = { fg = syntax.type },
  ["@type.qualifier"] = { fg = syntax.keyword },
  ["@attribute"] = { fg = syntax.attribute },
  ["@attribute.builtin"] = { fg = syntax.attribute },
  ["@annotation"] = { fg = syntax.attribute },

  ["@function"] = { fg = syntax.func },
  ["@function.builtin"] = { fg = syntax.builtin },
  ["@function.call"] = { fg = syntax.func },
  ["@function.macro"] = { fg = syntax.macro },
  ["@function.method"] = { fg = syntax.method },
  ["@function.method.call"] = { fg = syntax.method },
  ["@constructor"] = { fg = syntax.constructor },
  -- Lua's grammar calls the braces of a table a constructor.
  ["@constructor.lua"] = { fg = syntax.punctuation },

  ["@keyword"] = { fg = syntax.keyword },
  ["@keyword.conditional"] = { fg = syntax.conditional },
  ["@keyword.repeat"] = { fg = syntax.loop },
  ["@keyword.directive"] = { fg = syntax.macro },
  ["@keyword.directive.define"] = { fg = syntax.macro },
  ["@operator"] = { fg = syntax.operator },

  ["@string"] = { fg = syntax.string },
  ["@string.documentation"] = { fg = syntax.comment, italic = true },
  ["@string.regexp"] = { fg = syntax.escape },
  ["@string.escape"] = { fg = syntax.escape },
  ["@string.special"] = { fg = syntax.escape },
  ["@string.special.symbol"] = { fg = syntax.constant },
  ["@string.special.path"] = { fg = syntax.escape },
  ["@string.special.url"] = { fg = ui.link, underline = true },
  ["@character"] = { fg = syntax.character },
  ["@character.special"] = { fg = syntax.escape },

  ["@punctuation"] = { fg = syntax.punctuation },
  ["@punctuation.bracket"] = { fg = syntax.punctuation },
  ["@punctuation.delimiter"] = { fg = syntax.punctuation },
  ["@punctuation.special"] = { fg = syntax.escape },

  ["@comment"] = { link = "Comment" },
  ["@comment.documentation"] = { link = "Comment" },
  ["@comment.error"] = { fg = diag.error, bold = true },
  ["@comment.warning"] = { fg = diag.warn, bold = true },
  ["@comment.todo"] = { link = "Todo" },
  ["@comment.note"] = { fg = diag.info, bold = true },

  ["@tag"] = { fg = syntax.tag },
  ["@tag.builtin"] = { fg = syntax.tag },
  ["@tag.attribute"] = { fg = syntax.attribute },
  ["@tag.delimiter"] = { fg = syntax.punctuation },

  -- Data files are mostly keys, and a page of plain text says nothing. Same
  -- colour bat gives them.
  ["@property.json"] = { fg = syntax.attribute },
  ["@property.yaml"] = { fg = syntax.attribute },
  ["@property.toml"] = { fg = syntax.attribute },
  ["@property.css"] = { fg = syntax.attribute },

  -- Headings share one colour. The # marks carry the level, and a ladder of six
  -- hues would give each a meaning it does not have.
  ["@markup"] = { fg = ui.fg },
  ["@markup.heading"] = { fg = ui.accent, bold = true },
  ["@markup.strong"] = { fg = ui.fg_bright, bold = true },
  ["@markup.italic"] = { italic = true },
  ["@markup.strikethrough"] = { fg = ui.fg_muted, strikethrough = true },
  ["@markup.underline"] = { underline = true },
  ["@markup.quote"] = { fg = ui.fg_dim, italic = true },
  ["@markup.math"] = { fg = syntax.number },
  ["@markup.link"] = { fg = ui.link },
  ["@markup.link.label"] = { fg = ui.link },
  ["@markup.link.url"] = { fg = ui.link, underline = true },
  ["@markup.raw"] = { fg = syntax.string },
  -- A fenced block is coloured by its own language.
  ["@markup.raw.block"] = {},
  ["@markup.list"] = { fg = ui.accent_alt },
  ["@markup.list.checked"] = { fg = diag.ok },
  ["@markup.list.unchecked"] = { fg = ui.fg_muted },

  ["@diff.plus"] = { fg = git.added },
  ["@diff.minus"] = { fg = git.removed },
  ["@diff.delta"] = { fg = git.modified },

  -- ── LSP ───────────────────────────────────────────────────────────────────
  --
  -- Semantic tokens paint over treesitter. An empty group steps aside where
  -- treesitter already knew better, so opening a file does not flash from one
  -- set of colours to another when the server answers.

  ["@lsp.type.variable"] = {},
  ["@lsp.type.property"] = {},
  ["@lsp.type.comment"] = {},
  ["@lsp.type.keyword"] = {},
  ["@lsp.type.string"] = {},
  ["@lsp.type.number"] = {},
  ["@lsp.type.operator"] = {},
  ["@lsp.type.function"] = {},
  ["@lsp.type.method"] = {},
  ["@lsp.type.type"] = {},
  ["@lsp.type.class"] = {},
  ["@lsp.type.struct"] = { link = "@type" },
  ["@lsp.type.enum"] = { link = "@type" },
  ["@lsp.type.interface"] = { link = "@type" },
  ["@lsp.type.typeAlias"] = { link = "@type" },
  ["@lsp.type.typeParameter"] = { link = "@type" },
  ["@lsp.type.generic"] = { link = "@type" },
  ["@lsp.type.builtinType"] = { link = "@type.builtin" },
  ["@lsp.type.enumMember"] = { link = "@constant" },
  ["@lsp.type.namespace"] = { link = "@module" },
  ["@lsp.type.parameter"] = { link = "@variable.parameter" },
  ["@lsp.type.macro"] = { link = "@function.macro" },
  ["@lsp.type.decorator"] = { link = "@attribute" },
  ["@lsp.type.lifetime"] = { link = "@label" },
  ["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
  ["@lsp.type.selfTypeKeyword"] = { link = "@variable.builtin" },
  ["@lsp.type.escapeSequence"] = { link = "@string.escape" },
  ["@lsp.type.formatSpecifier"] = { link = "@punctuation.special" },
  ["@lsp.type.unresolvedReference"] = { undercurl = true, sp = diag.error },
  ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
  ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
  ["@lsp.mod.deprecated"] = { fg = syntax.deprecated, strikethrough = true },

  LspReferenceText = { bg = ui.selection },
  LspReferenceRead = { link = "LspReferenceText" },
  LspReferenceWrite = { bg = ui.selection, bold = true },
  LspReferenceTarget = { link = "LspReferenceText" },
  LspSignatureActiveParameter = { fg = ui.match, bold = true },
  -- None of this was typed by the person reading it, so it stays quiet.
  LspInlayHint = { fg = ui.fg_muted },
  LspCodeLens = { fg = ui.fg_muted },
  LspCodeLensSeparator = { fg = ui.border },
  LspInfoBorder = { link = "FloatBorder" },

  -- ── Diagnostics ───────────────────────────────────────────────────────────
  --
  -- Undercurled rather than recoloured: repainting the code would hide the very
  -- thing you are being asked to look at.

  DiagnosticError = { fg = diag.error },
  DiagnosticWarn = { fg = diag.warn },
  DiagnosticInfo = { fg = diag.info },
  DiagnosticHint = { fg = diag.hint },
  DiagnosticOk = { fg = diag.ok },
  DiagnosticUnderlineError = { undercurl = true, sp = diag.error },
  DiagnosticUnderlineWarn = { undercurl = true, sp = diag.warn },
  DiagnosticUnderlineInfo = { undercurl = true, sp = diag.info },
  DiagnosticUnderlineHint = { undercurl = true, sp = diag.hint },
  DiagnosticUnderlineOk = { undercurl = true, sp = diag.ok },
  DiagnosticUnnecessary = { fg = syntax.deprecated },
  DiagnosticDeprecated = { fg = syntax.deprecated, strikethrough = true },

  -- ── Diffs ─────────────────────────────────────────────────────────────────

  DiffAdd = { bg = wash.added },
  DiffChange = { bg = wash.modified },
  DiffDelete = { bg = wash.removed },
  DiffText = { bg = wash.modified_word },
  DiffTextAdd = { bg = wash.added_word },
  diffAdded = { fg = git.added },
  diffRemoved = { fg = git.removed },
  diffChanged = { fg = git.modified },
  diffFile = { fg = ui.fg, bold = true },
  diffOldFile = { fg = ui.fg_dim },
  diffNewFile = { fg = ui.fg_dim },
  diffIndexLine = { fg = ui.fg_dim },
  diffLine = { fg = ui.fg_dim },
  diffSubname = { fg = ui.fg_dim },

  -- ── Plugins ───────────────────────────────────────────────────────────────
  --
  -- Only what a plugin gets wrong by itself. Most link to the groups above, and
  -- those are left alone.

  GitSignsAdd = { fg = git.added },
  GitSignsChange = { fg = git.modified },
  GitSignsDelete = { fg = git.removed },
  GitSignsCurrentLineBlame = { fg = ui.fg_muted },
  GitSignsAddInline = { bg = wash.added_word },
  GitSignsChangeInline = { bg = wash.modified_word },
  GitSignsDeleteInline = { bg = wash.removed_word },
  MiniDiffSignAdd = { fg = git.added },
  MiniDiffSignChange = { fg = git.modified },
  MiniDiffSignDelete = { fg = git.removed },

  BlinkCmpMenuBorder = { link = "FloatBorder" },
  BlinkCmpDocBorder = { link = "FloatBorder" },
  BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
  BlinkCmpLabelMatch = { fg = ui.match },
  BlinkCmpLabelDeprecated = { fg = syntax.deprecated, strikethrough = true },
  BlinkCmpLabelDetail = { fg = ui.fg_muted },
  BlinkCmpLabelDescription = { fg = ui.fg_muted },
  BlinkCmpSource = { fg = ui.fg_muted },
  BlinkCmpGhostText = { fg = ui.fg_muted },
  CmpItemAbbrMatch = { fg = ui.match },
  CmpItemAbbrMatchFuzzy = { fg = ui.match },
  CmpItemAbbrDeprecated = { fg = syntax.deprecated, strikethrough = true },
  CmpItemMenu = { fg = ui.fg_muted },
  CmpGhostText = { fg = ui.fg_muted },
  CopilotSuggestion = { fg = ui.fg_muted },

  TelescopeNormal = { link = "NormalFloat" },
  TelescopeBorder = { link = "FloatBorder" },
  TelescopeTitle = { link = "FloatTitle" },
  TelescopeMatching = { fg = ui.match },
  TelescopeSelection = { fg = ui.fg_bright, bg = ui.selection, bold = true },
  TelescopeSelectionCaret = { fg = ui.accent, bg = ui.selection },
  TelescopePromptPrefix = { fg = ui.accent },
  TelescopeMultiSelection = { fg = ui.accent_alt },
  FzfLuaNormal = { link = "NormalFloat" },
  FzfLuaBorder = { link = "FloatBorder" },
  FzfLuaTitle = { link = "FloatTitle" },
  FzfLuaCursorLine = { link = "PmenuSel" },
  FzfLuaSearch = { link = "CurSearch" },

  SnacksPickerMatch = { fg = ui.match, bold = true },
  SnacksPickerDir = { fg = ui.fg_dim },
  SnacksPickerPathHidden = { fg = ui.fg_muted },
  SnacksPickerPathIgnored = { fg = ui.fg_muted },
  SnacksPickerGitStatusIgnored = { fg = ui.fg_muted },
  SnacksPickerKeymapRhs = { fg = ui.fg_muted },
  SnacksPickerBufFlags = { fg = ui.fg_muted },
  SnacksPickerPrompt = { fg = ui.accent },
  SnacksPickerSelected = { fg = ui.accent_alt },
  SnacksPickerTotals = { fg = ui.fg_dim },
  SnacksPickerTree = { fg = ui.border },
  SnacksPickerToggle = { fg = ui.fg_dim, bg = ui.panel },
  SnacksPickerListCursorLine = { bg = ui.selection },
  SnacksPickerGitStatusAdded = { fg = git.added },
  SnacksPickerGitStatusModified = { fg = git.modified },
  SnacksPickerGitStatusDeleted = { fg = git.removed },
  SnacksPickerGitStatusRenamed = { fg = git.renamed },
  SnacksPickerGitStatusStaged = { fg = git.staged },
  SnacksPickerGitStatusUntracked = { fg = git.untracked },
  SnacksPickerGitStatusUnmerged = { fg = git.conflict },
  SnacksDashboardHeader = { fg = ui.accent },
  SnacksDashboardIcon = { fg = ui.accent_alt },
  SnacksDashboardKey = { fg = ui.accent },
  SnacksDashboardDesc = { fg = ui.fg },
  SnacksDashboardFooter = { fg = ui.fg_dim },
  SnacksDashboardSpecial = { fg = ui.accent },
  SnacksDashboardDir = { fg = ui.fg_muted },
  SnacksInputBorder = { fg = ui.accent, bg = ui.float },
  SnacksInputTitle = { link = "FloatTitle" },
  SnacksInputIcon = { fg = ui.accent },
  SnacksIndent = { fg = ui.border },
  SnacksIndentScope = { fg = ui.fg_muted },
  IblIndent = { fg = ui.border },
  IblScope = { fg = ui.fg_muted },
  MiniIndentscopeSymbol = { fg = ui.fg_muted },
  TreesitterContext = { bg = ui.panel },
  TreesitterContextLineNumber = { fg = ui.fg_muted, bg = ui.panel },

  FlashBackdrop = { fg = ui.fg_muted },
  FlashMatch = { fg = ui.match },
  FlashCurrent = { fg = ui.match, bold = true },
  FlashLabel = { fg = ui.on_accent, bg = ui.accent, bold = true },
  FlashPrompt = { link = "MsgArea" },

  WhichKey = { fg = ui.accent },
  WhichKeyGroup = { fg = ui.accent_alt },
  WhichKeyDesc = { fg = ui.fg },
  WhichKeySeparator = { fg = ui.fg_muted },
  WhichKeyValue = { fg = ui.fg_muted },

  NeoTreeNormal = { fg = ui.fg, bg = ui.bg },
  NeoTreeNormalNC = { link = "NeoTreeNormal" },
  NeoTreeRootName = { fg = ui.accent, bold = true },
  NeoTreeDimText = { fg = ui.fg_muted },
  NeoTreeIndentMarker = { fg = ui.border },
  NeoTreeExpander = { fg = ui.fg_muted },
  NeoTreeDirectoryIcon = { link = "Directory" },
  NeoTreeDirectoryName = { link = "Directory" },
  NeoTreeModified = { fg = git.modified },
  NeoTreeTitleBar = { fg = ui.on_accent, bg = ui.accent },
  NeoTreeFloatTitle = { link = "FloatTitle" },
  NeoTreeFloatBorder = { link = "FloatBorder" },
  NeoTreeGitAdded = { fg = git.added },
  NeoTreeGitModified = { fg = git.modified },
  NeoTreeGitDeleted = { fg = git.removed },
  NeoTreeGitRenamed = { fg = git.renamed },
  NeoTreeGitStaged = { fg = git.staged },
  NeoTreeGitUnstaged = { fg = git.modified },
  NeoTreeGitUntracked = { fg = git.untracked },
  NeoTreeGitIgnored = { fg = ui.fg_muted },
  NeoTreeGitConflict = { fg = git.conflict, bold = true },
  NeoTreeTabActive = { link = "TabLineSel" },
  NeoTreeTabInactive = { link = "TabLine" },
  NeoTreeTabSeparatorActive = { fg = ui.border, bg = ui.panel },
  NeoTreeTabSeparatorInactive = { fg = ui.border, bg = ui.bg_deep },
  NvimTreeRootFolder = { fg = ui.accent, bold = true },
  NvimTreeIndentMarker = { fg = ui.border },
  NvimTreeGitNew = { fg = git.added },
  NvimTreeGitDirty = { fg = git.modified },
  NvimTreeGitDeleted = { fg = git.removed },
  NvimTreeGitRenamed = { fg = git.renamed },
  NvimTreeGitStaged = { fg = git.staged },
  NvimTreeGitMerge = { fg = git.conflict },
  NvimTreeGitIgnored = { fg = ui.fg_muted },

  -- The command line is where you type, so it wears the accent. Only a search
  -- changes it, to the colour of what it finds.
  NoiceCmdlineIcon = { fg = ui.accent },
  NoiceCmdlinePopupBorder = { fg = ui.accent },
  NoiceCmdlinePopupTitle = { fg = ui.accent },
  NoiceLspProgressTitle = { fg = ui.fg_muted },
  NoiceCmdlineIconSearch = { fg = ui.match },
  NoiceCmdlinePopupBorderSearch = { fg = ui.match },
  NoiceCmdlinePopupTitleSearch = { fg = ui.match },

  TroubleNormal = { fg = ui.fg, bg = ui.bg },
  TroubleNormalNC = { link = "TroubleNormal" },
  TroubleCount = { fg = ui.accent, bg = ui.panel },
  TroubleIndent = { fg = ui.border },
  TroublePos = { fg = ui.fg_muted },

  LazyButton = { fg = ui.fg, bg = ui.panel },
  LazyButtonActive = { fg = ui.on_accent, bg = ui.accent, bold = true },
  LazyH1 = { fg = ui.on_accent, bg = ui.accent, bold = true },
  LazyProgressDone = { fg = ui.accent, bold = true },
  LazyProgressTodo = { fg = ui.border, bold = true },
  MasonHeader = { fg = ui.on_accent, bg = ui.accent, bold = true },
  MasonHeaderSecondary = { fg = ui.on_accent, bg = ui.accent_alt, bold = true },
  MasonHighlight = { fg = ui.accent_alt },
  MasonHighlightBlock = { fg = ui.on_accent, bg = ui.accent_alt },
  MasonHighlightBlockBold = { fg = ui.on_accent, bg = ui.accent_alt, bold = true },
  MasonMuted = { fg = ui.fg_muted },
  MasonMutedBlock = { fg = ui.fg, bg = ui.panel },

  MiniIconsAzure = { fg = diag.hint },
  MiniIconsBlue = { fg = ui.accent_alt },
  MiniIconsCyan = { fg = diag.hint },
  MiniIconsGreen = { fg = diag.ok },
  MiniIconsGrey = { fg = ui.fg_dim },
  MiniIconsOrange = { fg = ui.accent },
  MiniIconsPurple = { fg = syntax.type },
  MiniIconsRed = { fg = diag.error },
  MiniIconsYellow = { fg = diag.warn },

  RenderMarkdownCode = { bg = ui.panel },
  RenderMarkdownCodeInline = { fg = syntax.string, bg = ui.panel },
  RenderMarkdownBullet = { fg = ui.accent_alt },
  RenderMarkdownTableHead = { fg = ui.fg_dim },
  RenderMarkdownTableRow = { fg = ui.border },

  DapStoppedLine = { bg = wash.modified },
  DapBreakpoint = { fg = diag.error },
  DapStopped = { fg = diag.warn },
}

for level = 1, 6 do
  groups["RenderMarkdownH" .. level .. "Bg"] = { fg = ui.accent, bg = ui.panel, bold = true }
end

-- What a completion or a symbol is, in the colour it has in the code. Every
-- plugin that shows kinds names its groups the same way after a prefix.
local kinds = {
  Array = syntax.punctuation,
  Boolean = syntax.boolean,
  Class = syntax.type,
  Color = syntax.constant,
  Constant = syntax.constant,
  Constructor = syntax.constructor,
  Enum = syntax.type,
  EnumMember = syntax.constant,
  Event = syntax.attribute,
  Field = syntax.field,
  File = ui.fg_dim,
  Folder = ui.accent_alt,
  Function = syntax.func,
  Interface = syntax.type,
  Key = syntax.attribute,
  Keyword = syntax.keyword,
  Method = syntax.method,
  Module = syntax.namespace,
  Namespace = syntax.namespace,
  Null = syntax.constant,
  Number = syntax.number,
  Object = syntax.type,
  Operator = syntax.operator,
  Package = syntax.namespace,
  Property = syntax.property,
  Reference = ui.link,
  Snippet = syntax.macro,
  String = syntax.string,
  Struct = syntax.type,
  Text = ui.fg_dim,
  TypeParameter = syntax.type,
  Unit = syntax.number,
  Value = syntax.constant,
  Variable = syntax.variable,
}

for kind, colour in pairs(kinds) do
  groups["LspKind" .. kind] = { fg = colour }
  for _, prefix in ipairs({
    "BlinkCmpKind",
    "CmpItemKind",
    "NoiceCompletionItemKind",
    "SnacksPickerIcon",
    "TroubleIcon",
    "NavicIcons",
  }) do
    groups[prefix .. kind] = { link = "LspKind" .. kind }
  end
end

for name, spec in pairs(groups) do
  vim.api.nvim_set_hl(0, name, spec)
end

-- ── :terminal ───────────────────────────────────────────────────────────────

for index, colour in ipairs({
  "#050806",
  "#ea7774",
  "#79d488",
  "#f5c66b",
  "#789dea",
  "#b99eea",
  "#60bfb8",
  "#9ca19d",
  "#838784",
  "#ff8a86",
  "#8ce99b",
  "#ffdc9c",
  "#8ab0fe",
  "#ccb0fe",
  "#73d2cb",
  "#e7eee9",
}) do
  vim.g["terminal_color_" .. (index - 1)] = colour
end
