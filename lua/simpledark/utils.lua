local M = {}

local nvim_set_hl = function(ns_id)
    return function(name, val)
        vim.api.nvim_set_hl(ns_id, name, val)
    end
end

M.highlight = nvim_set_hl(0)

M.gen_colors = function()
    local colors
    if vim.o.background == 'dark' then
        colors = {
            dark_1 = '#777777',
            dark_2 = '#5E5E5E',
            dark_3 = '#505050',
            dark_4 = '#3D3D3D',
            dark_5 = '#242424',
            dark_6 = '#121212',
            dark_7 = '#000000',
            libsimpledark_dark = '#1D1D1D',
            libsimpledark_dark_alt = '#303030',
            libsimpledark_popup = '#282828',
            libsimpledark_tree = '#242424',
            light_1 = '#FFFFFF',
            light_2 = '#FCFCFC',
            light_3 = '#F6F5F4',
            light_4 = '#DEDDDA',
            light_5 = '#C0BFBC',
            light_6 = '#B0AFAC',
            light_7 = '#9A9996',
            split_and_borders = '#4F4F4F',
            menu_selected = '#393939',
            error = '#FF0000',
            warn = '#FF6600',
            linehl_bg = '#9ACCCC',
        }
    else
        colors = {
            dark_1 = '#777777',
            dark_2 = '#5E5E5E',
            dark_3 = '#505050',
            dark_4 = '#3D3D3D',
            dark_5 = '#242424',
            dark_6 = '#121212',
            dark_7 = '#000000',
            light_1 = '#FFFFFF',
            light_2 = '#FCFCFC',
            light_3 = '#F6F5F4',
            light_4 = '#DEDDDA',
            light_5 = '#C0BFBC',
            light_6 = '#B0AFAC',
            light_7 = '#9A9996',
            error = '#FF0000',
            warn = '#FF6600',
            linehl_bg = '#9ACCCC',
        }
    end
    if vim.g.simpledark_darker then
        colors.libsimpledark_dark = '#000000'
        colors.libsimpledark_dark_alt = '#1c1c1c'
        colors.libsimpledark_tree = '#101010'
        colors.split_and_borders = '#1e1e1e'
    end

    if vim.g.simpledark_transparent then
        colors.libsimpledark_dark = 'none'
    end

    return colors
end

return M
