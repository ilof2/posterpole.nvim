-- All highlight groups live in this single module: every extra `require`
-- costs ~0.1ms on startup, so groups are split by sections, not by files.
local M = {}

---@param palette Palette
---@return table<string, table>
function M.setup(palette)
  local colors = palette.colors

  return {
    -- Basic
    Normal = { bg = palette.bgTransp, fg = colors.fg },
    NormalNC = { bg = palette.bgInactive, fg = colors.fg },
    EndOfBuffer = { bg = palette.bgTransp, fg = colors.comment },
    Function = { fg = colors.func, bold = true },
    Boolean = { fg = colors.type }, -- boolean constants
    Character = { fg = colors.string }, -- character constants
    Comment = { fg = colors.comment }, -- comments
    Constant = { fg = colors.constant, bold = true }, -- (preferred) any constant Delimiter = { fg = gray4 },          -- delimiter characters
    Float = { fg = colors.type }, -- float constants
    Error = { fg = colors.keyword }, -- (preferred) any erroneous construct
    Exception = { fg = colors.keyword }, -- 'try', 'catch', 'throw'
    Identifier = { fg = colors.keyword }, -- (preferred) any variable
    Keyword = { fg = colors.keyword }, -- any other keyword
    Conditional = { fg = colors.keyword }, -- conditionals
    Visual = { fg = colors.fg, bg = colors.comment },
    Repeat = { fg = colors.keyword }, -- loop keywords: 'for', 'while' etc
    Label = { fg = colors.keyword }, -- 'case', 'default', etc
    Number = { fg = colors.type }, -- number constant
    Operator = { fg = colors.operator }, -- '+', '*', 'sizeof' etc
    PreProc = { fg = colors.keyword }, -- (preferred) generic preprocessor
    Define = { fg = colors.keyword }, -- preprocessor '#define'
    Include = { fg = colors.keyword }, -- preprocessor '#include'
    Macro = { fg = colors.type }, -- macros
    PreCondit = { fg = colors.keyword }, -- preprocessor conditionals '#if', '#endif' etc
    Special = { fg = colors.special }, -- (preferred) any special symbol
    SpecialChar = { link = "Special" }, -- special character in a constant
    Delimiter = { fg = colors.operator }, -- special character in a constant
    SpecialComment = { fg = colors.keyword }, -- special things inside comments
    Tag = { fg = colors.keyword }, -- can use <C-]> on this
    Statement = { fg = colors.keyword }, -- (preferred) any statement
    String = { fg = colors.string }, -- string constants
    Title = { fg = colors.fg },
    Type = { fg = colors.type }, -- (preferred) 'int', 'long', 'char' etc
    StorageClass = { fg = colors.type }, -- 'static', 'volatile' etc
    Structure = { fg = colors.type }, -- 'struct', 'union', 'enum' etc
    Typedef = { fg = colors.func }, -- 'typedef'
    Todo = { fg = colors.black, bg = colors.directory }, -- (preferred) 'TODO' keywords in comments

    Added = { fg = colors.string },
    Removed = { fg = colors.keyword },
    Changed = { fg = colors.constant },
    DiffAdd = { bg = colors.diffAdded },
    DiffDelete = { fg = colors.fg, bg = colors.diffDel },
    DiffText = { bg = colors.diffChanged },
    DiffChange = { bg = colors.diffChanged },
    DiffAdded = { link = "Added" },
    DiffRemoved = { link = "Removed" },
    DiffChanged = { link = "Changed" },

    DiagnosticError = { fg = colors.diffDel },
    DiagnosticWarn = { fg = colors.constant },
    DiagnosticInfo = { fg = colors.fg },
    DiagnosticHint = { fg = colors.func },
    DiagnosticOk = { fg = colors.string },
    WarningMsg = { fg = colors.constant, force = true },
    ErrorMsg = { fg = colors.keyword, force = true },
    Cursor = { reverse = true },
    lCursor = { reverse = true },
    CurSearch = { fg = colors.black, bg = colors.constant },
    CursorLine = { bg = colors.bgDim },
    Search = { fg = colors.black, bg = colors.keyword },
    NvimInternalError = { bg = colors.keyword, fg = colors.black },
    QuickFixLine = { fg = colors.constant },
    Directory = { fg = colors.directory },
    MoreMsg = { fg = colors.directory },
    ModeMsg = { link = "String" },
    WinBar = { fg = colors.fg, bg = nil },
    WinBarNC = { fg = colors.fg, bg = nil },
    WinSeparator = { fg = colors.comment, bg = nil },
    NormalFloat = { fg = colors.fg, bg = nil },
    DiagnosticUnderlineError = { underline = true },
    DiagnosticUnderlineWarn = { underline = true },
    DiagnosticUnderlineInfo = { underline = true },
    DiagnosticUnderlineHint = { underline = true },
    DiagnosticUnderlineOk = { underline = true },
    PmenuSel = { link = "Visual" },
    Pmenu = { fg = colors.special, bg = colors.bgSurface },
    Scrollbar = { bg = palette.bgDark },
    PmenuSbar = { bg = palette.bgDark },
    Question = { fg = colors.string },
    LineNr = { fg = colors.comment },
    StatusLine = { fg = colors.string },
    StatusLineNC = { fg = colors.string, bg = colors.bgDim },
    TabLine = { fg = colors.string, bg = palette.bgTransp }, -- Tab title
    TabLineSel = { fg = colors.black, bg = colors.fg }, -- Curent tab title
    Folded = { fg = colors.comment },

    -- Treesitter
    ["@punctuation.bracket"] = { fg = colors.operator },
    ["@variable"] = { fg = colors.variable },
    ["@variable.member"] = { fg = colors.special },
    ["@function.call"] = { fg = colors.func, bold = true },
    ["@function"] = { fg = colors.func, bold = true },
    ["@property"] = { fg = colors.special },

    ["@type.python"] = { fg = colors.type, bold = true },
    ["@attribute.builtin.python"] = { fg = colors.type, bold = true },
    ["@module"] = { fg = colors.special },

    ["@function.macro.rust"] = { link = "Type" },
    ["@lsp.typemod.variable.readonly.python"] = { link = "Constant" },

    ["@tag.attribute.html"] = { link = "Special" },
    ["@character.special.html"] = { fg = colors.directory },
    ["@tag.attribute.xml"] = { link = "Special" },

    -- LSP
    LspSignatureActiveParameter = { underline = true },
    -- Rust
    ["@lsp.type.property.rust"] = { link = "@variable" },
    ["@lsp.type.macro.rust"] = { link = "@function.macro.rust" },
    ["@lsp.type.namespace.rust"] = { link = "Special" },
    -- Lua
    ["@lsp.type.property.lua"] = { link = "Special" },

    -- aerial.nvim
    AerialClass = { link = "Type" },
    AerialFunction = { link = "Special" },

    -- beacon.nvim
    Beacon = { link = "Visual" },

    -- blink.cmp
    BlinkCmpMenu = { link = "Pmenu" },
    BlinkCmpDoc = { link = "Pmenu" },

    BlinkCmpMenuBorder = { link = "WinSeparator" },
    BlinkCmpDocBorder = { link = "WinSeparator" },
    BlinkCmpSignatureHelpBorder = { link = "WinSeparator" },

    BlinkCmpMenuSelection = { link = "Visual" },
    BlinkCmpLabel = { link = "Special" },
    BlinkCmpLabelDeprecated = { fg = colors.comment, strikethrough = true },
    BlinkCmpLabelMatch = { link = "PmenuSel" },
    BlinkCmpGhostText = { link = "Comment" },

    BlinkCmpKindText = { link = "String" },
    BlinkCmpKindFunction = { link = "Function" },
    BlinkCmpKindVariable = { link = "@variable" },
    BlinkCmpKindEnum = { link = "Constant" },
    BlinkCmpKindSnippet = { link = "Macro" },
    BlinkCmpKindField = { fg = colors.directory },
    BlinkCmpKindClass = { link = "Type" },
    BlinkCmpKindConstant = { link = "Constant" },
    BlinkCmpKindMethod = { link = "Function" },
    BlinkCmpKindTypeParameter = { link = "Type" },
    BlinkCmpKindProperty = { link = "Constant" },
    BlinkCmpKindKeyword = { link = "Constant" },

    -- nvim-cmp
    CmpItemMenu = { link = "Pmenu" },
    CmpItemAbbrMatch = { link = "PmenuSel" },
    CmpItemKindFunction = { link = "Function", force = true },
    CmpItemKindMethod = { link = "Function" },
    CmpItemKindClass = { link = "Type", force = true },
    CmpItemKindSnippet = { link = "Normal" },
    CmpItemKindConstant = { link = "Constant" },
    CmpItemKindEnum = { link = "Constant" },
    CmpItemKindVariable = { link = "@variable" },
    CmpItemKindKeyword = { link = "Keyword" },
    CmpItemKindFolder = { link = "Directory" },

    -- nvim-dap-ui
    debugPC = { bg = colors.diffDel },
    DapUIDecoration = { link = "Keyword" },
    DapUIFloatBorder = { link = "Keyword" },
    DapUIWatchesEmpty = { link = "Keyword" },
    DapUIWatchesError = { link = "Keyword" },
    DapUIStop = { link = "Keyword" },
    DapUIStopNC = { link = "Keyword" },
    DapUIModifiedValue = { fg = colors.special, bold = true },
    DapUIStoppedThread = { link = "Special" },
    DapUIWatchesValue = { link = "Constant" },
    DapUIStepOver = { link = "Directory" },
    DapUIStepInto = { link = "Directory" },
    DapUIStepBack = { link = "Directory" },
    DapUIStepOut = { link = "Directory" },

    DapUIStepOverNC = { link = "Directory" },
    DapUIStepIntoNC = { link = "Directory" },
    DapUIStepBackNC = { link = "Directory" },
    DapUIStepOutNC = { link = "Directory" },
    DapUIBreakpointsPath = { link = "Directory" },
    DapUILineNumber = { link = "Directory" },
    DapUIScope = { link = "Directory" },
    DapUIWinSelect = { fg = colors.directory, bold = true },
    DapUIType = { link = "Type" },
    DapUISource = { link = "Type" },
    DapUIBreakpointsInfo = { link = "String" },
    DapUIBreakpointsCurrentLine = { fg = colors.string, bold = true },
    DapUIThread = { link = "String" },

    DapUIPlayPause = { link = "String" },
    DapUIRestart = { fg = colors.string, bold = true },

    DapUIPlayPauseNC = { link = "String" },
    DapUIRestartNC = { link = "String" },

    -- fzf-lua
    FzfLuaHeaderText = { link = "Label" },
    FzfLuaLiveSym = { link = "Label" },
    FzfLuaHeaderBind = { link = "Normal" },
    FzfLuaBufName = { link = "Macro" },
    FzfLuaBackdrop = { link = "Normal" },
    FzfLuaPathLineNr = { link = "LineNr" },
    FzfLuaBufNr = { link = "LineNr" },
    FzfLuaBufFlagCur = { link = "Keyword" },
    FzfLuaBufFlagAlt = { link = "Directory" },
    FzfLuaPathColNr = { link = "Directory" },
    FzfLuaTabTitle = { link = "Directory" },
    FzfLuaTabMarker = { link = "Delimiter" },
    FzfLuaScrollFloatEmpty = { link = "Normal" },
    FzfLuaDirPart = { link = "String" },
    FzfLuaFzfMatch = { link = "CurSearch" },
    FzfLuaSearch = { link = "CurSearch" },
    FzfLuaLivePrompt = { link = "Keyword" },

    -- mini.statusline
    MiniStatuslineModeVisual = { fg = colors.black, bg = colors.constant },
    MiniStatuslineModeInsert = { fg = colors.black, bg = colors.string },
    MiniStatuslineModeCommand = { fg = colors.black, bg = colors.directory },
    MiniStatuslineModeNormal = { fg = colors.black, bg = colors.special },
    MiniStatuslineFileinfo = { fg = colors.string, bg = colors.bgSurface },
    MiniStatuslineDevinfo = { fg = colors.string, bg = colors.bgSurface },
    MiniStatuslineFilename = { fg = colors.string, bg = palette.bgTransp },
    MiniStatuslineInactive = { fg = colors.string, bg = palette.bgTransp },

    -- neo-tree.nvim
    -- NeoTreeFileNameOpened
    -- NeoTreeRootName
    NeoTreeModified = { fg = colors.directory },
    NeoTreeGitAdded = { fg = colors.string },
    NeoTreeGitDeleted = { fg = colors.keyword },
    NeoTreeGitModified = { fg = colors.special },
    NeoTreeGitConflict = { fg = colors.constant },
    NeoTreeGitUntracked = { fg = colors.type },

    -- neotest
    NeotestPassed = { fg = colors.string },
    NeotestFailed = { fg = colors.keyword },
    NeotestRunning = { fg = colors.constant, bold = true },
    NeotestSkipped = { fg = colors.comment },
    NeotestFocused = { fg = colors.special, underline = true },
    NeotestFile = { fg = colors.fg },
    NeotestDir = { link = "Directory" },
    -- NeotestIndent
    -- NeotestExpandMarker
    NeotestAdapterName = { fg = colors.keyword },
    -- NeotestMarked
    -- NeotestTarget
    NeotestWatching = { link = "Type" },
    NeotestNamespace = { link = "Type" },
    NeotestWinSelect = { link = "Directory" },
    NeotestMarked = { link = "QuickFixLine" },
    NeotestTarget = { link = "Keyword" },

    -- nvim-notify
    NotifyERRORBorder = { bg = palette.bgDark },
    NotifyWARNBorder = { bg = palette.bgDark },
    NotifyINFOBorder = { bg = palette.bgDark },
    NotifyDEBUGBorder = { bg = palette.bgDark },
    NotifyTRACEBorder = { bg = palette.bgDark },

    NotifyERRORIcon = { link = "DiagnosticError" },
    NotifyWARNIcon = { link = "DiagnosticWarn" },
    NotifyINFOIcon = { link = "DiagnosticOk" },
    NotifyDEBUGIcon = { link = "DiagnosticInfo" },
    NotifyTRACEIcon = { link = "MoreMsg" },

    NotifyERRORTitle = { link = "DiagnosticError" },
    NotifyWARNTitle = { link = "DiagnosticWarn" },
    NotifyINFOTitle = { link = "DiagnosticOk" },
    NotifyDEBUGTitle = { link = "DiagnosticInfo" },
    NotifyTRACETitle = { link = "MoreMsg" },

    NotifyERRORBody = { bg = palette.bgDark },
    NotifyWARNBody = { bg = palette.bgDark },
    NotifyINFOBody = { bg = palette.bgDark },
    NotifyDEBUGBody = { bg = palette.bgDark },
    NotifyTRACEBody = { bg = palette.bgDark },
    NotifyBackground = { bg = palette.bgDark },

    -- render-markdown.nvim
    RenderMarkdownH1Bg = { bg = colors.diffAdded, bold = true },
    RenderMarkdownH2Bg = { bg = colors.diffDel, bold = true },
    RenderMarkdownH3Bg = { bg = colors.diffChanged, bold = true },
    RenderMarkdownH4Bg = { bg = colors.comment, bold = true },
    RenderMarkdownH5Bg = { bg = colors.comment, bold = true },
    RenderMarkdownH6Bg = { bg = colors.comment, bold = true },
    RenderMarkdownCode = { bg = colors.bgSurface },

    -- trouble.nvim
    TroubleCount = { fg = colors.string },

    -- which-key.nvim
    WhichKey = { bg = palette.bgDark },
    WhichKeyBorder = { link = "Delimiter" },
    WhichKeyDesc = { fg = colors.constant },
    WhichKeyGroup = { fg = colors.fg },
    WhichKeyIcon = { fg = colors.func },
    WhichKeyIconAzure = { fg = colors.diffAdded },
    WhichKeyIconBlue = { fg = colors.func },
    WhichKeyIconCyan = { fg = colors.directory },
    WhichKeyIconGreen = { fg = colors.string },
    WhichKeyIconGrey = { fg = colors.comment },
    WhichKeyIconOrange = { fg = colors.constant },
    WhichKeyIconPurple = { fg = colors.type },
    WhichKeyIconRed = { fg = colors.keyword },
    WhichKeyIconYellow = { fg = colors.special },
    WhichKeyNormal = { bg = palette.bgDark },
    WhichKeySeparator = { fg = colors.comment },
    WhichKeyTitle = { fg = colors.special },
    WhichKeyValue = { fg = colors.fg },
  }
end

return M
