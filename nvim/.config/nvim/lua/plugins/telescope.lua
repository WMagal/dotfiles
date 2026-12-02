return {
    "nvim-telescope/telescope.nvim",

    dependencies = {
        "nvim-lua/plenary.nvim",
    },

    config = function()
        local telescope = require("telescope")
        local builtin   = require("telescope.builtin")

        telescope.setup({})

        -- Procurar arquivo
        vim.keymap.set(
            "n",
            "<leader>ff",
            builtin.find_files
        )

        -- Pesquisar dentro do arquivo atual
        vim.keymap.set(
            "n",
            "<leader>fs",
            builtin.current_buffer_fuzzy_find
        )

        -- Pesquisar texto no repo atual
        vim.keymap.set("n", "<leader>fg", function()
            local file = vim.api.nvim_buf_get_name(0)

            if file == "" then
                print("Nenhum arquivo aberto")
                return
            end

            local dir = vim.fn.fnamemodify(file, ":h")

            local result = vim.system({
                "git",
                "-C",
                dir,
                "rev-parse",
                "--show-toplevel",
            }, {text = true}):wait()

            if result.code ~= 0 then
                print("Repositório Git não encontrado")
                return
            end

            builtin.live_grep({
                cwd = vim.trim(result.stdout),
            })
        end, {
            desc = "Buscar texto no repo atual",
        })

        -- Buffers abertos
        vim.keymap.set(
            "n",
            "<leader>fb",
            builtin.buffers
        )
    end,
}
