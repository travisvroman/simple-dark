-- Copyright (c) 2020-2026 Travis Vroman
-- MIT license, see LICENSE for more details.
local u = require('simpledark.utils')
local simpledark = {}
local colors = {}

colors = u.gen_colors()

local bg = vim.o.background == 'dark' and colors.libsimpledark_dark_alt or colors.dark_6
local fg = vim.o.background == 'dark' and colors.light_2 or colors.dark_1

simpledark.normal = {
    a = { fg = bg, bg = colors.light_7, gui = 'bold' },
    b = { fg = colors.teal_5, bg = vim.o.background == 'dark' and colors.dark_4 or colors.light_4 },
    c = { fg = fg, bg = bg },
}

simpledark.visual = {
    a = { fg = bg, bg = colors.light_7, gui = 'bold' },
    b = { fg = colors.blue_5, bg = bg },
}

simpledark.inactive = {
    b = { fg = fg, bg = bg },
    a = { fg = fg, bg = bg, gui = 'bold' },
}

simpledark.replace = {
    a = { fg = bg, bg = colors.light_7, gui = 'bold' },
    b = { fg = colors.purple_2, bg = colors.dark_4 },
    c = { fg = fg, bg = bg },
}

simpledark.insert = {
    a = { fg = bg, bg = colors.light_7, gui = 'bold' },
    b = { fg = colors.orange_1, bg = vim.o.background == 'dark' and colors.dark_4 or fg },
    c = { fg = fg, bg = bg },
}

return simpledark
