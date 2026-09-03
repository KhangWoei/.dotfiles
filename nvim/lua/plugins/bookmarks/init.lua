-- bookmarks.lua
local bookmarks = {
    "LintaoAmons/bookmarks.nvim",

    tag = "3.2.0",
    dependencies = {
        { "stevearc/dressing.nvim" },
        { "kkharji/sqlite.lua" }
    }
}

bookmarks.config = function()
    local opts = {}
    require("bookmarks").setup(opts)
end

bookmarks.keys = function()
    return require("plugins.bookmarks.keymaps")
end

return bookmarks
