return {
    {
        "saghen/blink.cmp",
        version = "1.*",

        opts = {
            keymap = {
                preset = "default",

                ["<CR>"] = {
                    "accept",
                    "fallback",
                },

            },

            completion = {
                documentation = {
                    auto_show          = true,
                    auto_show_delay_ms = 500,
                },
            },

            sources = {
                default = {
                    "lsp",
                    "path",
                    "snippets",
                    "buffer",
                },
            },
        },
    },
}    

