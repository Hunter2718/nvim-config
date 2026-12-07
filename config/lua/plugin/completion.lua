local cmp = require("blink.cmp")

-- Build the native fuzzy matcher when needed
cmp.build():pwait()

cmp.setup({
    keymap = {
        preset = "default",
    },

    fuzzy = {
        implementation = "rust",
    },

    sources = {
        default = {
            "lsp",
            "path",
            "snippets",
            "buffer",
        },
    },

    completion = {
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 250,
        },
    },

    -- Complete Neovim commands automatically
    cmdline = {
        completion = {
            menu = {
                auto_show = function()
                    return vim.fn.getcmdtype() == ":"
                end,
            },
        },
    },

    -- Display function parameters while typing
    signature = {
        enabled = true,
    },
})
