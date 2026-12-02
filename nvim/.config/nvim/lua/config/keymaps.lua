local keymap = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "

keymap("n", "<leader>w", "<cmd>w<CR>")
keymap("n", "<leader>q", "<cmd>q<CR>")

keymap("n", "<Esc>", "<cmd>nohlsearch<CR>")

keymap("n", "<C-h>", "<C-w>h")
keymap("n", "<C-j>", "<C-w>j")
keymap("n", "<C-k>", "<C-w>k")
keymap("n", "<C-l>", "<C-w>l")

keymap("n", "<leader>bn", "<cmd>bnext<CR>")
keymap("n", "<leader>bp", "<cmd>bprevious<CR>")

keymap("n", "<C-z>", "u", {desc = "Undo"})

keymap("n", "<S-Tab>", "<<", {desc = "Desindentar linha"})
keymap("i", "<S-Tab", "<C-d>", {desc = "Desindentar" })
keymap("v", "<S-Tab", "<gv", {desc = "Desindentar seleção"})

keymap("v", "<Tab>", ">gv", {desc = "Identar seleção"})

keymap(
    "n",
    "<S-Del>",
    '"_dd',
    {desc = "Delete line"}
)

keymap(
    "n",
    "gd",
    vim.lsp.buf.definition,
    {desc = "Go to definition"}
)

keymap(
    "n",
    "<leader>d",
    vim.diagnostic.open_float,
    {desc = "Mostrar diagnóstico"}
)

keymap(
    "n",
    "[d",
    function()
        vim.diagnostic.jump({count = 1})
    end,
    {desc = "Diagnóstico anterior"}
)

keymap(
    "n",
    "jd",
    function()
        vim.diagnostic.jump({count = 1})
    end,
    {desc = "Próximo diagnóstico"}
)

local function get_git_root()
    local current_file = vim.fn.expand("%:p")
    local current_dir  = vim.fn.fnamemodify(current_file, ":h")

    local git_dir = vim.fs.find(".git", {
        path   = current_dir,
        upward = true,
    })[1]

    if git_dir then
        return vim.fs.dirname(git_dir)
    end
    
    return vim.fn.getcwd()
end


keymap("n", "<leader>e", function()
    local root = get_git_root()

    vim.cmd(
        "Neotree toggle dir="
        .. vim.fn.fnameescape(root)
    )
end, {desc = "Explorer",}
)

local projects = require("config.projects")

keymap(
    "n",
    "<leader>r",
    projects.open_project
)

local function open_project_terminal()
    local current_dir = vim.fn.expand("%:p:h")

    local marker = vim.fs.find("platformio.ini", {
        path    = current_dir,
        upward  = true,
    })[1]

    if not marker then
        marker = vim.fs.find(".git", {
            path    = current_dir,
            upward  = true,
        })[1]
    end

    if not marker then
        print("Raiz do projeto não encontrada")
        return
    end

    local project_root = vim.fs.dirname(marker)

    vim.fn.system({
        "tmux",
        "split-window",
        "-h",
        "-c",
        project_root,
    })
end

keymap(
    "n",
    "<leader>tp",
    open_project_terminal
)

