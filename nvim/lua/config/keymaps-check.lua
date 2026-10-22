-- keymaps-check.lua
--
-- Flags keymap collisions before Neovim's own keymap table can silently hide
-- them. A plain vim.keymap.set on an lhs that's already globally mapped just
-- overwrites it -- by the time you scan the live keymap table, there's no
-- trace of what got clobbered. So this inspects each plugin's *declared*
-- `keys` spec (via lazy.nvim's own Config.plugins registry) up front, before
-- any of those specs actually register anything, and compares them against
-- each other directly.
--
-- Usage:
--   require("config.keymaps-check").build_global_registry()  -- call once, after lazy.setup()
--   require("config.keymaps-check").check_buffer_local(lhs, mode, source)  -- call from on_attach, before each buffer-local vim.keymap.set
--   :CheckKeymaps  -- re-run the global scan on demand

local M = {}

---@type table<string, {source: string, desc: string?}>
M._registry = nil

--- Normalize one plugin's `.keys` spec (function or table, per lazy.nvim's
--- LazyKeysSpec shape) into a flat list of { lhs, mode, desc }.
local function collect_plugin_keys(keys)
    local ok, resolved = pcall(function()
        return type(keys) == "function" and keys() or keys
    end)
    if not ok or type(resolved) ~= "table" then
        return {}
    end

    local out = {}
    for _, k in ipairs(resolved) do
        local modes = k.mode or "n"
        if type(modes) == "string" then
            modes = { modes }
        end
        for _, mode in ipairs(modes) do
            table.insert(out, { lhs = k[1], mode = mode, desc = k.desc })
        end
    end
    return out
end

--- Build the registry of global (non buffer-local) keymaps: every plugin's
--- declared `keys` spec, plus whatever else is already registered globally
--- (covers config/keymaps.lua and anything set outside a plugin spec).
--- Reports a WARN notification for every lhs+mode claimed by more than one
--- plugin.
function M.build_global_registry()
    local registry = {}

    local ok, lazy_config = pcall(require, "lazy.core.config")
    if ok then
        for name, plugin in pairs(lazy_config.plugins) do
            for _, entry in ipairs(collect_plugin_keys(plugin.keys)) do
                local id = entry.mode .. ":" .. entry.lhs
                local existing = registry[id]
                if existing and existing.source ~= name then
                    vim.notify(
                        ("Keymap collision on %s (mode %s): %s vs %s"):format(
                            entry.lhs, entry.mode, existing.source, name
                        ),
                        vim.log.levels.WARN
                    )
                end
                registry[id] = { source = name, desc = entry.desc }
            end
        end
    end

    -- fill in anything already globally mapped outside the plugin-spec system
    -- (config/keymaps.lua, core defaults, etc.) without re-checking for
    -- collisions -- if two of these clobbered each other, the evidence is
    -- already gone by this point.
    for _, mode in ipairs({ "n", "v", "x", "i", "o", "t", "c" }) do
        for _, m in ipairs(vim.api.nvim_get_keymap(mode)) do
            local id = mode .. ":" .. m.lhs
            if not registry[id] then
                registry[id] = { source = "global (non-plugin)", desc = m.desc }
            end
        end
    end

    M._registry = registry
    return registry
end

--- Warn if a buffer-local keymap about to be set would shadow an existing
--- global one. Call this from on_attach's mapping helper, before
--- vim.keymap.set -- this is the <leader>ca-style bug (a buffer-local LSP
--- bind silently taking priority over a global plugin bind for the same key).
function M.check_buffer_local(lhs, mode, source)
    if not M._registry then
        M.build_global_registry()
    end
    local existing = M._registry[mode .. ":" .. lhs]
    if existing then
        vim.notify(
            ("Buffer-local keymap %s (%s, from %s) shadows the global bind from %s"):format(
                lhs, mode, source, existing.source
            ),
            vim.log.levels.WARN
        )
    end
end

vim.api.nvim_create_user_command("CheckKeymaps", function()
    local registry = M.build_global_registry()
    print(("Checked %d global keymaps -- see :messages for any collisions."):format(vim.tbl_count(registry)))
end, { desc = "Re-scan global keymaps for collisions" })

return M
