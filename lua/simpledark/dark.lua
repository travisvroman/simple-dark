local u = require('simpledark.utils')
local colors = u.gen_colors()

local hl = u.highlight

local M = {}

local set_terminal_color = function()
    vim.g.terminal_color_0 = colors.light_5 --libsimpledark_dark
    vim.g.terminal_color_1 = colors.light_2
    vim.g.terminal_color_2 = colors.light_2
    vim.g.terminal_color_3 = colors.light_3
    vim.g.terminal_color_4 = colors.light_2
    vim.g.terminal_color_5 = colors.light_3
    vim.g.terminal_color_6 = colors.light_2
    vim.g.terminal_color_7 = colors.light_4
    vim.g.terminal_color_8 = colors.light_7
    vim.g.terminal_color_9 = colors.light_1
    vim.g.terminal_color_10 = colors.light_1
    vim.g.terminal_color_11 = colors.light_2
    vim.g.terminal_color_12 = colors.light_1
    vim.g.terminal_color_13 = colors.light_1
    vim.g.terminal_color_14 = colors.light_1
    vim.g.terminal_color_15 = colors.light_3
    vim.g.terminal_color_background = colors.libsimpledark_dark
    vim.g.terminal_color_foreground = colors.light_4
end

M.set = function()
    set_terminal_color()

    -- UI highlight
    hl('Normal', { fg = colors.light_4, bg = colors.libsimpledark_dark })
    hl('NormalFloat', { fg = colors.light_4, bg = colors.libsimpledark_popup })
    hl('FloatBorder', { fg = colors.light_3, bg = colors.libsimpledark_popup })
    hl('ColorColumn', { bg = colors.libsimpledark_dark_alt })
    hl('Cursor', { fg = colors.libsimpledark_dark, bg = colors.light_5 })
    hl('CursorLine', { bg = colors.libsimpledark_dark_alt })
    hl('CursorColumn', { bg = colors.libsimpledark_dark_alt })
    hl('Directory', { fg = colors.light_1, bg = colors.libsimpledark_dark })
    hl('DiffAdd', { fg = colors.light_3, bg = colors.libsimpledark_dark })
    hl('DiffChange', { fg = colors.light_3, bg = colors.libsimpledark_dark })
    hl('DiffDelete', { fg = colors.light_1, bg = colors.libsimpledark_dark })
    hl('DiffText', { fg = colors.light_2, bg = colors.libsimpledark_dark })
    hl('EndOfBuffer', { fg = colors.libsimpledark_dark, bg = colors.libsimpledark_dark })
    hl('ErrorMsg', { fg = colors.error, bg = colors.libsimpledark_dark, underline = true })
    hl('VertSplit', { fg = colors.split_and_borders, bg = colors.libsimpledark_dark })
    hl('WinSeparator', { link = 'VertSplit' })
    hl('Folded', { fg = colors.dark_1, bg = colors.libsimpledark_dark })
    hl('FoldColumn', { fg = colors.dark_1, bg = colors.libsimpledark_dark })
    hl('SignColumn', { fg = colors.dark_2, bg = colors.libsimpledark_dark })
    hl('IncSearch', { fg = colors.dark_4, bg = colors.light_4 })
    hl('LineNr', { fg = colors.dark_2, bg = colors.libsimpledark_dark })
    hl('CursorLineNr', {
        fg = colors.light_7,
        bg = vim.g.simpledark_disable_cursorline and 'NONE' or colors.libsimpledark_dark_alt,
    })
    hl('MatchParen', { fg = colors.light_4, bold = true })
    hl('ModeMsg', { fg = colors.light_4, bg = colors.libsimpledark_dark_alt })
    hl('MoreMsg', { fg = colors.light_4, bg = colors.libsimpledark_dark_alt })
    hl('NonText', { fg = colors.dark_4 })
    hl('Pmenu', { fg = colors.light_4, bg = colors.libsimpledark_popup })
    hl('PmenuSel', { fg = colors.light_4, bg = colors.menu_selected })
    hl('PmenuSbar', { bg = colors.dark_3 })
    hl('PmenuThumb', { bg = colors.dark_1 })
    hl('Question', { fg = colors.light_1, bg = colors.libsimpledark_dark })
    hl('Search', { fg = colors.dark_4, bg = colors.light_4 })
    hl('SpecialKey', { fg = colors.dark_2, bg = colors.libsimpledark_dark })
    hl('StatusLine', { fg = colors.light_4, bg = colors.libsimpledark_dark_alt })
    hl('StatusLineNC', { fg = colors.light_4, bg = colors.libsimpledark_dark })
    hl('Tabline', { fg = colors.light_4, bg = colors.libsimpledark_dark_alt })
    hl('TablineFill', { fg = colors.light_4, bg = colors.libsimpledark_dark_alt })
    hl('TablineSel', { fg = colors.light_4, bg = colors.libsimpledark_dark })
    hl('Title', { bold = true })
    hl('Visual', { bg = colors.linehl_bg, fg = colors.dark_5 })
    hl('VisualNOS', { bg = colors.linehl_bg, fg = colors.dark_5 })
    hl('WarningMsg', { fg = colors.warn, bold = true })
    hl('WildMenu', { fg = colors.light_4, bg = colors.light_5 })

    -- Syntax highlight
    hl('Comment', { fg = colors.dark_1 })
    hl('Constant', { fg = colors.light_2 })
    hl('String', { fg = colors.light_7 })
    hl('Character', { fg = colors.light_7 })
    hl('Number', { fg = colors.light_1 })
    hl('Boolean', { fg = colors.light_1, bold = true })
    hl('Float', { fg = colors.light_3 })
    hl('Identifier', { fg = colors.light_2 })
    hl('Function', { fg = colors.light_2 })
    hl('Statement', { fg = colors.light_2, bold = true })
    hl('Conditional', { fg = colors.light_2, bold = true })
    hl('Repeat', { fg = colors.light_2, bold = true })
    hl('Label', { fg = colors.light_2 }) -- was purple_2
    hl('Operator', { fg = colors.light_2 })
    hl('Keyword', { fg = colors.light_2, bold = true })
    hl('Exception', { fg = colors.light_2, bold = true })
    hl('PreProc', { fg = colors.light_2 })
    hl('Include', { fg = colors.light_4 })
    hl('Define', { fg = colors.light_2, bold = true })
    hl('Macro', { fg = colors.light_2 })
    hl('PreCondit', { fg = colors.light_2, bold = true })
    hl('Type', { fg = colors.light_3 }) -- was teal_2
    hl('StorageClass', { fg = colors.light_2, bold = true })
    hl('Structure', { fg = colors.light_2, bold = true }) -- was teal_2
    hl('TypeDef', { fg = colors.light_2, bold = true })
    hl('cTypeDef', { fg = colors.light_4, bold = true }) -- new
    hl('Special', { fg = colors.light_2 })
    hl('SpecialChar', { fg = colors.light_2 })
    hl('Tag', { fg = colors.light_2 })
    hl('Delimiter', { fg = colors.light_2 })
    hl('SpecialComment', { fg = colors.dark_2, bold = true })
    hl('Debug', { fg = colors.light_2 })
    hl('Underlined', { underline = true })
    hl('Ignore', { fg = colors.light_4 })
    hl('Error', { fg = colors.error, underline = true })
    hl('SpellBad', { fg = colors.light_3, underline = true, sp = colors.light_3 })
    hl('SpellCap', { fg = colors.light_3, underline = true, sp = colors.light_3 })
    hl('SpellRare', { fg = colors.light_3, underline = true, sp = colors.light_3 })
    hl('SpellLocale', { fg = colors.light_3, underline = true, sp = colors.light_3 })
    hl('Todo', { fg = colors.light_2, bold = true })
    hl('Whitespace', { fg = colors.dark_4 })

    --- Treesitter highlight
    hl('@error', { fg = colors.error })
    hl('@text.literal', { fg = colors.light_4 })
    hl('@text.literal.markdown', { fg = colors.light_4 })
    hl('@text.literal.markdown.inline', { fg = colors.light_4 })
    hl('@text.title', { fg = colors.light_2, bold = true })
    hl('@text.emphasis', { fg = colors.light_2, italic = true })
    hl('@text.strong', { fg = colors.light_2, bold = true })
    hl('@text.uri', { fg = colors.light_3, underline = true })
    hl('@textReference', { fg = colors.light_3 })
    hl('@text.underline', { underline = true })
    hl('@text.todo', { fg = colors.light_2, bold = true })
    hl('@text.note', { fg = colors.light_3, bold = true })
    hl('@text.warning', { fg = colors.warn, bold = true })
    hl('@text.danger', { fg = colors.light_3, bold = true })
    hl('@comment', { fg = colors.dark_2 })
    hl('@punctuation', { fg = colors.light_4 })
    hl('@punctuation.special', { fg = colors.light_2 })
    hl('@punctuation.bracket', { fg = colors.light_4 })
    hl('@punctuation.delimiter', { fg = colors.light_4 })
    hl('@constant', { fg = colors.light_2 })
    hl('@constant.builtin', { fg = colors.light_2, bold = true })
    hl('@constant.macro', { fg = colors.light_3, bold = true }) -- was orange_2
    hl('@define', { fg = colors.light_3, bold = true }) -- was orange_2
    hl('@macro', { fg = colors.light_2, bold = true }) -- was orange_2
    hl('@string', { fg = colors.light_1 })
    hl('@string.escape', { fg = colors.light_1 })
    hl('@string.escape.c', { fg = colors.light_1 })
    hl('cSpecial', { fg = colors.light_3 }) -- handle \t, \n, etc.
    hl('cFormat', { fg = colors.light_2 }) -- handle %s, %f, etc.
    hl('@stringEscape', { fg = colors.light_1 })
    hl('@string.special', { fg = colors.light_1 }) -- was blue_2
    hl('@string.regex', { fg = colors.light_1 })
    hl('@character', { fg = colors.light_3 })
    hl('@character.special', { fg = colors.light_3 })
    hl('@number', { fg = colors.light_1 })
    hl('@boolean', { fg = colors.light_1, bold = true })
    hl('@float', { fg = colors.light_3 })
    hl('@function', { fg = colors.light_1 }) -- was blue_2
    hl('@function.method.call', { fg = colors.light_1 }) -- was blue_2
    hl('@function.builtin', { fg = colors.light_1 }) -- was blue_2
    hl('@function.macro', { fg = colors.light_1, bold = true }) -- was blue_2
    hl('@attribute', { fg = colors.light_4 })
    hl('@annotation', { fg = colors.light_2 })
    hl('@parameter', { fg = colors.light_2 })
    hl('@parameter.reference', { fg = colors.light_2 })
    hl('@method', { fg = colors.light_3 })
    hl('@method.call', { fg = colors.light_3 })
    hl('@field', { fg = colors.light_5 }) -- was light_4
    hl('@property', { fg = colors.light_5 }) -- was teal_2
    hl('@constructor', { fg = colors.light_3 })
    hl('@conditional', { fg = colors.light_2, bold = true })
    hl('@repeat', { fg = colors.light_2, bold = true })
    hl('@label', { fg = colors.light_2 }) -- was purple_2 NOTE: this is also counting 'case' and 'default' in C/C++ switch cases
    hl('@operator', { fg = colors.light_2 })
    hl('@keyword', { fg = colors.light_3, bold = true }) -- was orange_2
    hl('@keyword.function', { fg = colors.light_2, bold = true })
    hl('@keyword.operator', { fg = colors.light_2, bold = true }) -- , bold = true
    hl('@exception', { fg = colors.light_2, bold = true })
    hl('@variable', { fg = colors.light_2 }) -- was light_4
    hl('@variable.builtin', { fg = colors.light_2, bold = true })
    hl('@variable.parameter', { fg = colors.light_1 })
    hl('@variable.other', { fg = colors.light_2 })
    hl('@type', { fg = colors.light_2 })
    hl('@type.builtin', { fg = colors.light_2 }) -- , bold = true
    hl('@type.qualifire', { fg = colors.light_2 })
    hl('@type.definition', { fg = colors.light_2, bold = true })
    hl('@storageclass', { fg = colors.light_3, bold = true })
    hl('@structure', { fg = colors.light_2, bold = true }) -- was teal_2
    hl('@namespace', { fg = colors.light_2 })
    hl('@include', { fg = colors.light_3, bold = true })
    hl('@preproc', { fg = colors.light_2 })
    hl('@debug', { fg = colors.light_2 })
    hl('@tag', { fg = colors.light_2 })
    hl('@tag.delimiter', { fg = colors.light_4 })
    hl('@tag.attribute', { fg = colors.light_2 })

    -- LSP semantic tokens
    hl('@lsp.type.class', { link = '@type' })
    hl('@lsp.type.decorator', { link = '@function' })
    hl('@lsp.type.enum', { link = '@type' })
    hl('@lsp.type.enumMember', { link = '@type' })
    hl('@lsp.type.function', { link = '@function' })
    hl('@lsp.type.interface', { link = '@type' })
    hl('@lsp.type.macro', { link = '@macro' })
    hl('@lsp.type.method', { link = '@function' })
    hl('@lsp.type.namespace', { link = '@namespace' })
    hl('@lsp.type.parameter', { link = '@parameter' })
    hl('@lsp.type.property', { link = '@property' })
    hl('@lsp.type.struct', { link = '@structure' })
    hl('@lsp.type.type', { link = '@type' })
    hl('@lsp.type.typeParameter', { link = '@type' })
    hl('@lsp.type.variable', { link = '@variable' })
    hl('@lsp.type.keyword', { link = '@keyword' })

    hl('@diff.plus', { link = 'DiffAdd' })
    hl('@diff.minus', { link = 'DiffDelete' })
    hl('@diff.delta', { link = 'DiffChange' })

    hl('@text', { fg = colors.light_4, bg = 'NONE' }) -- Legacy
    hl('@markup.strong', { bold = true })
    hl('@markup.italic', { italic = true })
    hl('@markup.underline', { underline = true })
    hl('@markup.strikethrough', { strikethrough = true })
    hl('@markup.heading', { fg = colors.light_2, bold = true })
    hl('@markup.raw', { fg = colors.light_2, bg = 'NONE' })
    hl('@markup.raw.markdown', { fg = colors.light_2, bg = 'NONE' })
    hl('@markup.raw.markdown_inline', { fg = colors.light_2, bg = 'NONE' })
    hl('@markup.link.label', { fg = colors.light_2 })
    hl('@markup.link.url', { fg = colors.light_2 })
    hl('@markup.list.markdown', { fg = colors.light_4, bold = true })
    hl('@markup.list.checked', { link = 'Todo' })
    hl('@markup.list.unchecked', { link = 'Todo' })
    hl('@textReference', { fg = colors.light_2 })
    hl('@stringEscape', { fg = colors.light_1, bold = true })

    -- Zig
    hl('@function.call.zig', { fg = colors.light_3 })

    -- Typescript fix
    hl('typescriptParens', { fg = colors.light_4, bg = 'NONE' })
    -- A custome thing to make cmp doc border invisible
    hl('CmpNDocBorder', { fg = colors.split_and_borders, bg = colors.libsimpledark_dark })

    hl('htmlTag', { fg = colors.light_2 })
    hl('htmlEndTag', { fg = colors.light_2 })
    hl('htmlTagName', { fg = colors.light_2 })
    hl('htmlSpecialTagName', { fg = colors.light_2 })
    hl('htmlArg', { fg = colors.light_2 })

    hl('NvimTreeRootFolder', { fg = colors.light_4 })
    hl('NvimTreeFolderIcon', { fg = colors.light_4 })
    hl('NvimTreeFolderName', { fg = colors.light_4, bold = true })
    hl('NvimTreeEmptyFolderName', { fg = colors.light_4, bold = true })
    hl('NvimTreeOpenedFolderName', { fg = colors.light_4, bold = true })
    hl('NvimTreeVertSplit', { fg = colors.libsimpledark_dark, bg = colors.libsimpledark_dark })
    hl('NvimTreeNormal', { bg = colors.libsimpledark_tree })
    hl('NvimTreeEndOfBuffer', { fg = colors.libsimpledark_tree, bg = colors.libsimpledark_tree })

    hl('BufferLineIndicatorSelected', { bg = colors.libsimpledark_dark })
    hl('BufferLineFill', { bg = colors.libsimpledark_dark_alt })

    -- Telescope nvim
    hl('TelescopePromptBorder', { fg = colors.split_and_borders })
    hl('TelescopeResultsBorder', { fg = colors.split_and_borders })
    hl('TelescopePreviewBorder', { fg = colors.split_and_borders })
    hl('TelescopeNormal', { fg = colors.light_4 })
    hl('TelescopeSelection', { fg = colors.light_4 })
    hl('TelescopeMultiSelection', { fg = colors.light_4 })
    hl('TelescopeMatching', { fg = colors.light_4, bold = true })
    hl('TelescopePromptPrefix', { fg = colors.light_4, bold = true })

    hl('LspReferenceText', { bg = colors.light_7 })
    hl('LspReferenceRead', { bg = colors.light_7 })
    hl('LspReferenceWrite', { bg = colors.light_7 })
    hl('DiagnosticError', { fg = colors.error })
    hl('DiagnosticWarn', { fg = colors.warn })
    hl('DiagnosticHint', { fg = colors.light_4 })
    hl('DiagnosticInfo', { fg = colors.light_5 })
    hl('DiagnosticUnused', { fg = colors.light_7 })

    hl('CocHighlightText', { bg = colors.light_7 })
    hl('CocHighlightRead', { bg = colors.light_7 })
    hl('CocHighlightWrite', { bg = colors.light_7 })

    hl('CmpItemKind', { fg = colors.light_4 })

    hl('GitSignsAddLn', { fg = colors.light_2, bg = colors.light_6 })
    hl('GitSignsChangeLn', { fg = colors.light_4, bg = colors.light_5 })
    hl('GitSignsCurrentLineBlame', { fg = colors.dark_2 })

    hl('SnacksPicker', { link = 'Normal' })
    hl('SnacksPickerBorder', { link = 'Normal' })
    hl('SnacksPickerDir', { fg = 'NONE', bg = 'NONE', nocombine = true })
    hl('SnacksPickerDirectory', { fg = 'NONE', bg = 'NONE', nocombine = true })
    hl('SnacksIndent', { fg = colors.dark_1, bg = 'NONE', nocombine = true })
    hl('SnacksPickerListCursorLine', { link = 'PmenuSel' })
    hl('SnacksPickerPreviewCursorLine', { fg = 'none', bg = 'none', nocombine = true })

    hl('CompileModeMessage', { underline = true })
    hl('CompileModeMessageRow', { fg = colors.light_1 })
    hl('CompileModeMessageCol', { fg = colors.light_3 })
    hl('CompileModeError', { fg = colors.error })
    hl('CompileModeWarning', { fg = colors.warn })
    hl('CompileModeInfo', { fg = colors.light_4 })
    hl('CompileModeCommandOutput', { fg = '#6699ff' })
    hl('CompileModeDirectoryMessage', { fg = '#6699ff' })
    hl('CompileModeOutputFile', { fg = '#9966cc' })
    hl('CompileModeCheckResult', { fg = '#ff9966', bold = true })
    hl('CompileModeCheckTarget', { fg = '#ff9966' })
    hl('CompileModeErrorLocus', { link = 'Visual' })

    hl('BlinkCmpMenu', { link = 'Pmenu' })
    hl('BlinkCmpMenuBorder', { link = 'FloatBorder' })
    hl('BlinkCmpMenuSelection', { link = 'PmenuSel' })
    hl('BlinkCmpScrollBarThumb', { link = 'PmenuThumb' })
    hl('BlinkCmpScrollBarGutter', { link = 'PmenuSbar' })
    hl('BlinkCmpLabel', { fg = colors.light_4, bg = 'NONE' })
    hl('BlinkCmpLabelMatch', { fg = colors.light_3, bg = 'NONE', bold = true })

    hl('NeogitDiffAdd', { link = 'DiffAdd' })
    hl('NeogitDiffAddHighlight', { link = 'DiffAdd' })
    hl('NeogitDiffDelete', { link = 'DiffDelete' })
    hl('NeogitDiffDeleteHighlight', { link = 'DiffDelete' })
    hl('NeogitDiffContext', { link = 'Normal' })
    hl('NeogitDiffContextHighlight', { link = 'Normal' })
    hl('NeogitDiffAddCursor', { fg = colors.light_3, bg = colors.libsimpledark_dark_alt })
    hl('NeogitDiffContextCursor', { link = 'CursorLine' })
    hl('NeogitDiffDeleteCursor', { fg = colors.light_1, bg = colors.libsimpledark_dark_alt })
end

return M
