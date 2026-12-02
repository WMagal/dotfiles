return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",

    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
        "nvim-tree/nvim-web-devicons",
    },

    opts = function(_, opts)
        -- Load custom Zero icon
        local icons = require("zero.icons")

        -- Configure file type icons
        local devicons = require("nvim-web-devicons")

        if not devicons.has_loaded() then
            devicons.setup({
                default               = true,
                color_icons           = true,
                override_by_extension = icons.devicons,
            })
        else
            devicons.set_icon(icons.devicons)
        end

        -- Configure neo-tree interface icons
        opts.default_component_configs = vim.tbl_deep_extend(
            "force",
            opts.default_component_configs or {},
            icons.neotree
        )

        return opts
    end,

    config = function()
        require("neo-tree").setup({
            filesystem = {
                follow_current_file = {
                    enable = true,
                },
            },
        })
    end,
}
