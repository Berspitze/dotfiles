return {
    "ionide/Ionide-vim",
    ft = { "fsharp", "fsharp_project" },

    config = function()
        -- Show tooltips when cursor stops moving
        vim.api.nvim_create_autocmd("CursorHold", {
            pattern = { "*.fs", "*.fsi", "*.fsx" },
            callback = function()
                vim.fn["fsharp#showTooltip"]()
            end,
        })

        -- Format on save, not every CursorHold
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

