-- dap/keymaps.lua

return {
    { "<F5>",       function() require("dap").continue() end,                                              desc = "DAP: Continue" },
    { "<F6>",       function() require("dap").step_over() end,                                             desc = "DAP: Step Over" },
    { "<F7>",       function() require("dap").step_into() end,                                             desc = "DAP: Step Into" },
    { "<F8>",       function() require("dap").step_out() end,                                              desc = "DAP: Step Out" },
    { "<leader>b",  function() require("dap").toggle_breakpoint() end,                                     desc = "Toggle [B]reakpoint" },
    { "<leader>bc", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end,  desc = "Toggle [B]reakpoint, [C]onditional" },
    { "<leader>rc", function() require("dap").run_to_cursor() end,                                         desc = "[R]un to [C]ursor" },
    { "<leader>di", function() require("dapui").eval(nil, { enter = true }) end,                           desc = "[D]ebug [I]nspect" },
    { "<leader>sd", function() require("dapui").open() end,                                                desc = "[S]how [D]ebug UI" }
}
