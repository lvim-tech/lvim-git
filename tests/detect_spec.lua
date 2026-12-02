-- "No repository here" is remembered per directory, and has to be forgotten once a repository can have appeared (`git init`, a clone
-- into the directory): lvim-git itself and every plugin that asks `backend.detect` would otherwise not see it until a restart.

describe("lvim-git: a repository created after the first look")

for _, event in ipairs({ "DirChanged", "FocusGained", "ShellCmdPost", "TermLeave", "BufWritePost" }) do
    it("is seen after " .. event, function()
        require("lvim-git").setup({})
        local backend = require("lvim-git.backend")
        local dir = vim.fn.tempname()
        vim.fn.mkdir(dir, "p")
        eq(nil, (backend.detect(dir)))
        vim.fn.mkdir(dir .. "/.git", "p")
        vim.api.nvim_exec_autocmds(event, { pattern = event == "DirChanged" and "global" or "*" })
        eq(vim.fs.normalize(dir), vim.fs.normalize(backend.detect(dir) or "nil"))
    end)
end
