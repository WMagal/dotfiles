-- local project = vim.fs.normalize(
--    vim.fn.expand("~/projects/zero.vim/")
-- )
return {
    {
        "WMagal/zero.vim",
        branch   = "feat/telescope",
        name     = "zero.vim",
        lazy     = false,
        priority = 1000,

        config = function()
            vim.cmd.colorscheme("zero")

            -- Recarrega todos os módulos do tema
            local function reload_zero()
                for name in pairs(package.loaded) do
                    if name == "zero" or name:match("^zero%.") then
                        package.loaded[name] = nil
                    end
                end

                local ok, err = pcall(vim.cmd.colorscheme, "zero")

                if not ok then
                    vim.notify(err, vim.log.levels.ERROR)
                    return
                end

                vim.notify("Zero theme reloaded", vim.log.levels.INFO)
            end

            -- Comando manuala :ZeroReload
            vim.api.nvim_create_user_command("ZeroReload", reload_zero, {})

            -- Recarregamento automático ao salvar
            local group = vim.api.nvim_create_augroup("ZeroThemeDev", {
                clear = true,
            })

            vim.api.nvim_create_autocmd("BufWritePost", {
                group    = group,
                pattern  = "*.lua",
                callback = function(args)
                    local file = vim.fs.normalize(
                        vim.api.nvim_buf_get_name(args.buf)
                    )

                    if file:sub(1, #project + 1) ~= project .. "/" then
                        return
                    end
                    
                    if vim.g.colors_name == "zero" then
                        reload_zero()
                    end
                end,
            })
        end,
    },
}

