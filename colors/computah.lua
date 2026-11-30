-- computah: the colours of bahaatantaoui.com. light is the page (sky), dark is computah's screen.
-- nvim reads the terminal's background at startup, so it follows ghostty, which follows macOS.
vim.cmd("hi clear")
vim.g.colors_name = "computah"

local dark = vim.o.background == "dark"
local c = dark and {
  bg = "#24393e", bg2 = "#2e474d", bg3 = "#34525a", fg = "#e6efef", sub = "#a9c2c5", dim = "#7593a0", line = "#58767b", hair = "#3d585e",
  accent = "#ffc233", coral = "#ff9a86", green = "#a8e0b0", blue = "#9ec8d6", plum = "#e0b0d0", cyan = "#8fd0cf", paper = "#f4efe3",
  mark = "#ffc233", markfg = "#1c2e33", add = "#2c4a40", del = "#4a3434", chg = "#2f4a55",
} or {
  bg = "#bfd9db", bg2 = "#b1cdd0", bg3 = "#d4e6e7", fg = "#1c2e33", sub = "#3f5a60", dim = "#557378", line = "#6e969b", hair = "#a3c2c5",
  accent = "#8a4d00", coral = "#b83a2b", green = "#2f6b3a", blue = "#2c5a66", plum = "#6b3d5e", cyan = "#3f6e74", paper = "#f4efe3",
  mark = "#ffc233", markfg = "#1c2e33", add = "#c4dcc8", del = "#e3c6bf", chg = "#cfe2e3",
}

local hl = function(g, o) vim.api.nvim_set_hl(0, g, o) end
local groups = {
  Normal = { fg = c.fg, bg = c.bg }, NormalNC = { fg = c.fg, bg = c.bg }, NormalFloat = { fg = c.fg, bg = c.bg2 },
  FloatBorder = { fg = c.line, bg = c.bg2 }, FloatTitle = { fg = c.accent, bg = c.bg2 },
  Cursor = { fg = c.bg, bg = c.accent }, CursorLine = { bg = c.bg2 }, CursorColumn = { bg = c.bg2 },
  CursorLineNr = { fg = c.accent }, LineNr = { fg = c.line }, SignColumn = { bg = c.bg },
  ColorColumn = { bg = c.bg2 }, VertSplit = { fg = c.hair }, WinSeparator = { fg = c.hair }, EndOfBuffer = { fg = c.bg },
  Visual = { bg = c.mark, fg = c.markfg }, VisualNOS = { bg = c.mark, fg = c.markfg },
  Search = { bg = c.bg3, fg = c.fg, underline = true }, IncSearch = { bg = c.mark, fg = c.markfg }, CurSearch = { bg = c.mark, fg = c.markfg },
  Substitute = { bg = c.mark, fg = c.markfg }, MatchParen = { fg = c.accent, underline = true },
  Pmenu = { fg = c.fg, bg = c.bg2 }, PmenuSel = { fg = c.markfg, bg = c.mark }, PmenuSbar = { bg = c.bg2 }, PmenuThumb = { bg = c.line },
  StatusLine = { fg = c.sub, bg = c.bg2 }, StatusLineNC = { fg = c.dim, bg = c.bg2 }, TabLine = { fg = c.dim, bg = c.bg2 },
  TabLineSel = { fg = c.fg, bg = c.bg }, TabLineFill = { bg = c.bg2 }, WinBar = { fg = c.sub }, Folded = { fg = c.dim, bg = c.bg2 },
  NonText = { fg = c.hair }, Whitespace = { fg = c.hair }, SpecialKey = { fg = c.hair }, Conceal = { fg = c.dim },
  Directory = { fg = c.blue }, Title = { fg = c.fg }, Question = { fg = c.accent }, MoreMsg = { fg = c.accent },
  ModeMsg = { fg = c.sub }, ErrorMsg = { fg = c.coral }, WarningMsg = { fg = c.accent }, QuickFixLine = { bg = c.bg3 },
  DiffAdd = { bg = c.add }, DiffDelete = { bg = c.del }, DiffChange = { bg = c.chg }, DiffText = { bg = c.bg3, underline = true },
  SpellBad = { undercurl = true, sp = c.coral }, SpellCap = { undercurl = true, sp = c.accent },

  Comment = { fg = c.dim, italic = true }, Constant = { fg = c.coral }, String = { fg = c.green }, Character = { fg = c.green },
  Number = { fg = c.coral }, Boolean = { fg = c.coral }, Float = { fg = c.coral },
  Identifier = { fg = c.fg }, Function = { fg = c.accent }, Statement = { fg = c.blue }, Keyword = { fg = c.blue },
  Conditional = { fg = c.blue }, Repeat = { fg = c.blue }, Operator = { fg = c.sub }, Exception = { fg = c.coral },
  PreProc = { fg = c.plum }, Include = { fg = c.blue }, Type = { fg = c.plum }, StorageClass = { fg = c.blue },
  Structure = { fg = c.plum }, Special = { fg = c.cyan }, Delimiter = { fg = c.sub }, Todo = { fg = c.markfg, bg = c.mark },
  Error = { fg = c.coral }, Underlined = { underline = true },

  ["@variable"] = { fg = c.fg }, ["@variable.builtin"] = { fg = c.plum }, ["@variable.parameter"] = { fg = c.fg },
  ["@variable.member"] = { fg = c.fg }, ["@property"] = { fg = c.fg }, ["@function.builtin"] = { fg = c.accent },
  ["@function.call"] = { fg = c.accent }, ["@function.method.call"] = { fg = c.accent }, ["@constructor"] = { fg = c.plum },
  ["@type.builtin"] = { fg = c.plum }, ["@module"] = { fg = c.sub }, ["@punctuation"] = { fg = c.sub },
  ["@punctuation.bracket"] = { fg = c.sub }, ["@punctuation.delimiter"] = { fg = c.sub }, ["@tag"] = { fg = c.blue },
  ["@tag.attribute"] = { fg = c.sub }, ["@markup.heading"] = { fg = c.fg, bold = true }, ["@markup.strong"] = { bold = true },
  ["@markup.italic"] = { italic = true }, ["@markup.link"] = { fg = c.blue, underline = true }, ["@markup.raw"] = { fg = c.accent },
  ["@markup.math"] = { fg = c.cyan }, ["@markup.list"] = { fg = c.accent }, ["@markup.quote"] = { fg = c.sub, italic = true },
  ["@comment.todo"] = { fg = c.markfg, bg = c.mark },

  DiagnosticError = { fg = c.coral }, DiagnosticWarn = { fg = c.accent }, DiagnosticInfo = { fg = c.blue }, DiagnosticHint = { fg = c.dim },
  DiagnosticOk = { fg = c.green }, DiagnosticUnderlineError = { undercurl = true, sp = c.coral },
  DiagnosticUnderlineWarn = { undercurl = true, sp = c.accent }, DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
  DiagnosticUnderlineHint = { undercurl = true, sp = c.dim }, DiagnosticVirtualTextError = { fg = c.coral, bg = c.bg2 },
  DiagnosticVirtualTextWarn = { fg = c.accent, bg = c.bg2 }, LspInlayHint = { fg = c.dim, italic = true },
  LspReferenceText = { bg = c.bg3 }, LspReferenceRead = { bg = c.bg3 }, LspReferenceWrite = { bg = c.bg3, underline = true },

  GitSignsAdd = { fg = c.green }, GitSignsChange = { fg = c.accent }, GitSignsDelete = { fg = c.coral },
  TelescopeBorder = { fg = c.line, bg = c.bg2 }, TelescopeNormal = { bg = c.bg2 }, TelescopeSelection = { bg = c.bg3, fg = c.fg },
  TelescopeMatching = { fg = c.accent, underline = true }, TelescopePromptPrefix = { fg = c.accent }, TelescopeTitle = { fg = c.accent },
  NvimTreeNormal = { fg = c.fg, bg = c.bg }, NvimTreeFolderName = { fg = c.fg }, NvimTreeOpenedFolderName = { fg = c.fg },
  NvimTreeFolderIcon = { fg = c.line }, NvimTreeRootFolder = { fg = c.accent }, NvimTreeGitDirty = { fg = c.accent },
  NvimTreeGitNew = { fg = c.green }, NvimTreeIndentMarker = { fg = c.hair }, NvimTreeWinSeparator = { fg = c.hair },
  WhichKey = { fg = c.accent }, WhichKeyGroup = { fg = c.blue }, WhichKeyDesc = { fg = c.fg }, WhichKeySeparator = { fg = c.dim },
  BlinkCmpMenu = { bg = c.bg2 }, BlinkCmpMenuBorder = { fg = c.line, bg = c.bg2 }, BlinkCmpMenuSelection = { fg = c.markfg, bg = c.mark },
  BlinkCmpLabelMatch = { fg = c.accent, underline = true }, BlinkCmpGhostText = { fg = c.dim, italic = true },
  BlinkCmpKind = { fg = c.dim }, BlinkCmpDoc = { bg = c.bg2 }, BlinkCmpDocBorder = { fg = c.line, bg = c.bg2 },
  TreesitterContext = { bg = c.bg2 }, TreesitterContextLineNumber = { fg = c.accent, bg = c.bg2 },
  TodoBgTODO = { fg = c.markfg, bg = c.mark }, TodoFgTODO = { fg = c.accent },
}
for g, o in pairs(groups) do hl(g, o) end

-- the 16 terminal colours inside :terminal (pi and claude in a split) match ghostty's
local term = dark
  and { "#1c2e33", "#ff9a86", "#a8e0b0", "#ffc233", "#9ec8d6", "#e0b0d0", "#8fd0cf", "#c9d8d9", "#7593a0", "#ffb3a3", "#c0ebc6", "#ffd36b", "#b8dbe6", "#ecc6df", "#a9e0df", "#f4efe3" }
  or { "#1c2e33", "#b83a2b", "#2f6b3a", "#8a4d00", "#2c5a66", "#6b3d5e", "#3f6e74", "#f4efe3", "#557378", "#c9503f", "#3d7f49", "#a85f00", "#3a6f7d", "#84507a", "#4f838a", "#f9f6ee" }
for i, col in ipairs(term) do vim.g["terminal_color_" .. (i - 1)] = col end

-- what lualine shows: the same colours, the mode name in amber
return c
