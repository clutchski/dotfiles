-- The main branch of nvim-treesitter only installs parsers (using
-- tree-sitter-cli); highlighting has to be started per buffer.
return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "go", "ruby", "rust", "typescript", "javascript", "python",
            "lua", "bash", "json", "yaml", "toml", "html", "css",
            "markdown", "markdown_inline", "vim", "vimdoc",
        })
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                -- fails for filetypes without a parser
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
