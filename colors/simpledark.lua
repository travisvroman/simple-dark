vim.cmd('hi clear')

if vim.fn.exists('syntax_on') then
    vim.cmd('syntax reset')
end

vim.o.termguicolors = true
vim.g.colors_name = 'simpledark'

if vim.o.background == 'dark' then
    local simpledark_dark = require('simpledark.dark')
    simpledark_dark.set()
else
    local simpledark_light = require('simpledark.light')
    simpledark_light.set()
end
