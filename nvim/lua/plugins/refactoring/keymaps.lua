-- refactoring/keymaps.lua

return {
    {
        "<leader>rf",
        function() require("refactoring").select_refactor() end,
        mode = { "n", "x" },
        desc = "[R]e[f]actor Menu",
    },
    {
        -- extract_func/extract_var/inline_var return an expr string ("g@" + motion)
        -- that Neovim itself must interpret to drive operatorfunc -- the mapping has
        -- to be expr=true, or the returned string is just discarded and the refactor
        -- silently never happens.
        "<leader>re",
        function() return require("refactoring").extract_func() end,
        mode = "x",
        expr = true,
        desc = "[R]efactor [E]xtract Function",
    },
    {
        "<leader>rv",
        function() return require("refactoring").extract_var() end,
        mode = "x",
        expr = true,
        desc = "[R]efactor [V]ariable Extract",
    },
    {
        "<leader>ri",
        function() return require("refactoring").inline_var() end,
        mode = { "n", "x" },
        expr = true,
        desc = "[R]efactor [I]nline Variable",
    },
}
