-- Native LSP configuration
local servers = {
    rust_analyzer = {
        cmd = { "rust-analyzer" },
        filetypes = { "rust" },
        root_markers = { "Cargo.toml", "rust-project.json", ".git" },
    },

    clangd = {
        cmd = { "clangd", "--background-index" },
        filetypes = { "c", "cpp" },
        root_markers = {
            "compile_commands.json",
            "compile_flags.txt",
            ".clangd",
            ".git",
        },
    },

    bashls = {
        cmd = { "bash-language-server", "start" },
        filetypes = { "sh", "bash" },
        root_markers = { ".git" },
    },

    lua_ls = {
        cmd = { "lua-language-server" },
        filetypes = { "lua" },
        root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
    },

    pyright = {
        cmd = { "pyright-langserver", "--stdio" },
        filetypes = { "python" },
        root_markers = { "pyproject.toml", "pyrightconfig.json", ".git" },
    },

    marksman = {
        cmd = { "marksman", "server" },
        filetypes = { "markdown" },
        root_markers = { ".marksman.toml", ".git" },
    },

    html = {
        cmd = { "vscode-html-language-server", "--stdio" },
        filetypes = { "html" },
        root_markers = { "package.json", ".git" },
    },

    cssls = {
        cmd = { "vscode-css-language-server", "--stdio" },
        filetypes = { "css" },
        root_markers = { "package.json", ".git" },
    },
}

-- Register all language servers
for name, config in pairs(servers) do
    vim.lsp.config(name, config)
end

-- Enable automatic activation
vim.lsp.enable(vim.tbl_keys(servers))

-- Completion menu
vim.opt.completeopt = "menu,menuone,noselect,popup"

-- Configure functionality when an LSP attaches
vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(ev)
        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then return end

        local opts = { buffer = ev.buf }

        -- Navigation
        vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "<leader>gD", vim.lsp.buf.declaration, opts)
        vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>K", vim.lsp.buf.hover, opts)

        -- Editing
        vim.keymap.set("n", "<leader>R", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<F4>", vim.lsp.buf.code_action, opts)

    end,
})


-- Format on save when an attached LSP supports formatting
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("LspFormatOnSave", {
        clear = true,
    }),
    callback = function(ev)
        local clients = vim.lsp.get_clients({
            bufnr = ev.buf,
            method = "textDocument/formatting",
        })

        if #clients == 0 then return end

        vim.lsp.buf.format({
            bufnr = ev.buf,
            async = false,
            timeout_ms = 3000,
        })
    end,
})

