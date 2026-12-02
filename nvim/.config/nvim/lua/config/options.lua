local opt = vim.opt

opt.number         = true
opt.relativenumber = false

opt.tabstop     = 4
opt.shiftwidth  = 4
opt.softtabstop = 4
opt.expandtab   = true

opt.smartindent = true
opt.wrap        = false

opt.ignorecase = true
opt.smartcase  = true

opt.cursorline    = true
opt.termguicolors = true
opt.signcolumn    = "yes"

opt.scrolloff     = 8
opt.sidescrolloff = 8

opt.swapfile = false
opt.backup   = false

opt.undofile = true

-- Sempre mostrar statusline
opt.laststatus = 2

local function git_branch()
    local file = vim.api.nvim_buf_get_name(0)

    if file == "" then
        return ""
    end

    local dir = vim.fn.fnamemodify(file, ":h")

    local result = vim.fn.systemlist({
        "git",
        "-C",
        dir,
        "branch",
        "--show-current",
    })

    if vim.v.shell_error ~= 0 or not result[1] or result == "" then
        return ""
    end

    return "@ " .. result [1]
    
end

_G.git_branch = git_branch

vim.opt.statusline = "%f %m %= %{v:lua.git_branch()} "


