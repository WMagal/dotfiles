return {
    {
        "neovim/nvim-lspconfig",
        
        config = function()
            vim.lsp.config("clangd", {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--completion-style=detailed",
                },

                root_markers = {
                    "compile_commands.json",
                    "platformio.ini",
                    ".git",
                },
            })

            vim.lsp.enable("clangd")
        end,
    },
}

