local M = {}

local root = vim.fn.expand("~/")

function M.open_project()
    vim.cmd("Explore " .. vim.fn.fnameescape(root))
end

return M

