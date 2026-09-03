-- nvim-ufo/keymaps.lua

return {
    { "<leader>zc", function() require("ufo").closeAllFolds() end, desc = "Close All Folds" },
    { "<leader>cc", "zc",                                          desc = "[C]ollapse [C]urrent" },
    { "<leader>zo", function() require("ufo").openAllFolds() end,  desc = "Open All Folds" },
    { "<leader>ec", "zo",                                          desc = "[E]xpand [C]urrent" },
}
