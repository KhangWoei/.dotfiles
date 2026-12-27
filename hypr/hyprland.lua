-- Migrated from hyprland.conf

local mod = "ALT"
local terminal = "alacritty"
local fileManager = "dolphin"
local menu = "wofi"

-- ---- General  -----------------------------------------------
hl.config({
    general = {
        border_size = 6,
        col = {
            active_border   = "rgb(901030)",
            inactive_border = "rgba(333333aa)",
        },
    },
})

-- ---- AutoStart  ---------------------------------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("cliphist store")
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/wallpaper.sh random")
end)

-- ---- Input --------------------------------------------------
hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        touchpad     = {
            natural_scroll = true,
        },
    },
})

-- --- Keybinds ------------------------------------------------
hl.bind(mod .. " + SHIFT + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + SHIFT + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + SHIFT + D", hl.dsp.exec_cmd(menu .. " --show drun"))
hl.bind(mod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + R", hl.dsp.force_renderer_reload())
hl.bind(mod .. " + SHIFT + W", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/wallpaper.sh wofi"))
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("uwsm stop"))

-- Pane modes
hl.bind(mod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Desktops / Workspaces
hl.bind(mod .. " + D", hl.dsp.submap("desktops"))

hl.define_submap("desktops", "reset", function()
    for i = 0, 9 do
        hl.bind(tostring(i), hl.dsp.focus({ workspace = i }))
    end
    hl.bind("W", hl.dsp.submap("workspace"))
    hl.bind("M", hl.dsp.submap("monitor"))
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Move to workspace
hl.define_submap("workspace", "reset", function()
    for i = 0, 9 do
        hl.bind(tostring(i), hl.dsp.window.move({ workspace = i }))
    end
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Move to monitor
hl.define_submap("monitor", "reset", function()
    for i = 0, 9 do
        hl.bind(tostring(i), hl.dsp.workspace.move({ monitor = i }))
    end
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Moving focus
hl.bind(mod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + right", hl.dsp.focus({ direction = "right" }))

hl.bind(mod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Windows
hl.bind(mod .. " + W", hl.dsp.submap("windows"))

hl.define_submap("windows", "reset", function()
    hl.bind("S", hl.dsp.submap("swapwindows"))
    hl.bind("M", hl.dsp.submap("movewindows"))
    hl.bind("R", hl.dsp.submap("resizewindows"))
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Swap windows (stays in submap until ESCAPE)
hl.define_submap("swapwindows", "reset", function()
    hl.bind("H", hl.dsp.window.swap({ direction = "left" }))
    hl.bind("J", hl.dsp.window.swap({ direction = "down" }))
    hl.bind("K", hl.dsp.window.swap({ direction = "up" }))
    hl.bind("L", hl.dsp.window.swap({ direction = "right" }))
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Move windows (stays in submap until ESCAPE)
hl.define_submap("movewindows", "reset", function()
    hl.bind("H", hl.dsp.window.move({ direction = "left" }))
    hl.bind("J", hl.dsp.window.move({ direction = "down" }))
    hl.bind("K", hl.dsp.window.move({ direction = "up" }))
    hl.bind("L", hl.dsp.window.move({ direction = "right" }))
    hl.bind("space", hl.dsp.exec_cmd(
        "hyprctl activewindow -j | jq -e '.floating' && hyprctl dispatch focuswindow tiled || hyprctl dispatch focuswindow floating"))
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- Resize windows (stays in submap until ESCAPE)
hl.define_submap("resizewindows", "reset", function()
    hl.bind("H", hl.dsp.window.resize({ x = -30, y = 0, relative = true }))
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 30, relative = true }))
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -30, relative = true }))
    hl.bind("L", hl.dsp.window.resize({ x = 30, y = 0, relative = true }))
    hl.bind("ESCAPE", hl.dsp.submap("reset"))
end)

-- --- Device Settings --------------------------------------------------
local locked_repeat = { locked = true, repeating = true }

-- Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), locked_repeat)
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), locked_repeat)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), locked_repeat)

-- Microphone
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), locked_repeat)

-- Brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 10%+"), locked_repeat)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"), locked_repeat)

-- Monitors
hl.monitor({
    output   = "",
    mode     = "highres",
    position = "auto",
    scale    = 1,
})

-- --- Application Settings ---------------------------------------------

-- Obsidian
hl.window_rule({
    name    = "obsidian-opacity",
    match   = { class = "^(obsidian)$" },
    opacity = "1.0 0.50",
})
