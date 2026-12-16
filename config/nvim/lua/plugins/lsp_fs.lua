return {
    "ionide/Ionide-vim",
    ft = { "fsharp", "fsharp_project" },

    config = function()
        -- Ionide automatically enables its native LSP config.
        -- No manual fsautocomplete configuration is necessary.

        vim.api.nvim_create_autocmd("CursorHold", {
            pattern = { "*.fs", "*.fsi", "*.fsx" },
            callback = function()
                vim.fn["fsharp#showTooltip"]()
            end,
        })


        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = { "*.fs", "*.fsi", "*.fsx" },
            callback = function()
                vim.lsp.buf.format({
                    async = false,
                    timeout_ms = 5000,
                })
            end,
        })
    end,
}

