vim.opt.termguicolors = true

require("tokyonight").setup({
    style = "night",
    transparent = true,

    styles = {
        sidebars = "transparent",
        floats = "transparent",
    },

    on_highlights = function(hl, c)
        local groups = {
            "Normal",
            "NormalNC",
            "SignColumn",
            "EndOfBuffer",
            "WinSeparator",
            "CursorLine",

            -- Telescope
            "TelescopeNormal",
            "TelescopeBorder",
            "TelescopePromptNormal",
            "TelescopePromptBorder",
            "TelescopeResultsNormal",
            "TelescopeResultsBorder",
            "TelescopePreviewNormal",
            "TelescopePreviewBorder",
            "TelescopeSelection",
        }

        for _, group in ipairs(groups) do
            hl[group] = hl[group] or {}
            hl[group].bg = "NONE"
        end

        -- Opaque floating windows and completion menus
        local popup_bg = "#1f2335"

        hl.NormalFloat = { fg = c.fg, bg = popup_bg }
        hl.FloatBorder = { fg = c.border_highlight, bg = popup_bg }

        hl.Pmenu = { fg = c.fg, bg = popup_bg }
        hl.PmenuSel = { fg = c.fg, bg = "#343a55" }

        hl.BlinkCmpMenu = { fg = c.fg, bg = popup_bg }
        hl.BlinkCmpMenuBorder = { fg = c.border_highlight, bg = popup_bg }

        hl.BlinkCmpDoc = { fg = c.fg, bg = popup_bg }
        hl.BlinkCmpDocBorder = { fg = c.border_highlight, bg = popup_bg }

        -- Make the selected Telescope row visible
        hl.TelescopeSelection.bold = true

        -- Bar
        hl.StatusLine = {
            fg = c.fg,
            bg = c.bg_dark,
        }

        hl.StatusLineNC = {
            fg = c.fg_dark,
            bg = c.bg_dark,
        }
    end,
})

vim.cmd.colorscheme("tokyonight")
