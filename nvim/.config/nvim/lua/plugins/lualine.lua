return {
    {
        "nvim-lualine/lualine.nvim",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        opts = {
            options = {
                theme = "zero",

                section_separatos    = "",
                component_separators = "",

                globalstatus = true,
            },

            sections = {
                lualine_a = {"mode"},
                lualine_b = {"branch"},
                lualine_c = {
                    {
                        "filetype",
                        icon_only = true,
                        colored   = true,
                        separator = "",
                        padding   = {
                            left  = 1,
                            right = 0,
                        },
                    },
                    {
                        "filename",
                        path    = 0,
                        padding = {
                            left  = 0,
                            right = 1,
                        },
                    },
                },
                lualine_x = {},
                lualine_y = {},
                lualine_z = {"location"},
            },
        },
    },
}

