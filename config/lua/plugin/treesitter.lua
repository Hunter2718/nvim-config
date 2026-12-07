-- Enable Tree-sitter highlighting for supported filetypes
local languages = {
    "rust",
    "c",
    "cpp",
    "bash",
    "lua",
    "python",
    "markdown",
    "html",
    "css",
}

vim.api.nvim_create_autocmd("FileType", {
    pattern = languages,
    callback = function(ev)
        vim.treesitter.start(ev.buf)
    end,
})
