-- === Application Launchers ===
hl.bind("SUPER + Q", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + Space", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind("SUPER + X", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))
hl.bind("SUPER + I", hl.dsp.exec_cmd("dms ipc call settings focusOrToggle"))
hl.bind("SUPER + N", hl.dsp.exec_cmd("dms ipc call notifications toggle"))
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind("SUPER + Y", hl.dsp.exec_cmd("dms ipc call dankdash wallpaper"))
hl.bind("SUPER + TAB", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("kitty --title Hypr-Monitors-TUI-2_floating monitui"))
hl.bind("SUPER + T", hl.dsp.exec_cmd("dms ipc call theme toggle"))

-- === Cheat sheet
hl.bind("SUPER + SHIFT + Slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))

-- === Security ===
hl.bind("SUPER + L", hl.dsp.exec_cmd("dms ipc call lock lock"))
hl.bind("SUPER + CTRL + M", hl.dsp.exit())
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

-- === Audio Controls ===
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 3"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 3"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("dms ipc call mpris previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("dms ipc call mpris next"), { locked = true })
hl.bind(
    "CTRL + XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("dms ipc call mpris increment 3"),
    { locked = true, repeating = true }
)
hl.bind(
    "CTRL + XF86AudioLowerVolume",
    hl.dsp.exec_cmd("dms ipc call mpris decrement 3"),
    { locked = true, repeating = true }
)

-- === Brightness Controls ===
hl.bind(
    "XF86MonBrightnessUp",
    hl.dsp.exec_cmd('dms ipc call brightness increment 5 ""'),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86MonBrightnessDown",
    hl.dsp.exec_cmd('dms ipc call brightness decrement 5 ""'),
    { locked = true, repeating = true }
)
-- externals only
hl.bind("CTRL + XF86MonBrightnessDown", hl.dsp.exec_cmd("ddcutil setvcp 10 - 10"))
hl.bind("CTRL + XF86MonBrightnessUp", hl.dsp.exec_cmd("ddcutil setvcp 10 + 10"))

-- === Window Management ===
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind("ALT + Return", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + G", hl.dsp.group.toggle())
hl.bind("SUPER + ALT + right", hl.dsp.group.next())
hl.bind("SUPER + ALT + left", hl.dsp.group.prev())
-- hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("dms ipc call window-rules toggle"))

-- === Focus Navigation ===
hl.bind("ALT + tab", hl.dsp.window.cycle_next({ next = true }))
hl.bind("ALT + SHIFT + tab", hl.dsp.window.cycle_next({ prev = true }))
hl.bind("SUPER + left", hl.dsp.focus({ direction = "l" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "d" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "u" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "r" }))

-- === Window Movement ===
hl.bind("SUPER + CTRL + left", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind("SUPER + CTRL + down", hl.dsp.window.move({ direction = "d", group_aware = true }))
hl.bind("SUPER + CTRL + up", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind("SUPER + CTRL + right", hl.dsp.window.move({ direction = "r", group_aware = true }))

-- === Resize Windows ===
hl.bind("SUPER + SHIFT + right", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * 20 / 100), y = 0, relative = true }))
end)
hl.bind("SUPER + SHIFT + left", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * -20 / 100), y = 0, relative = true }))
end)
hl.bind("SUPER + SHIFT + up", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * -20 / 100), relative = true }))
end)
hl.bind("SUPER + SHIFT + down", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * 20 / 100), relative = true }))
end)

-- === Move to Monitor ===
hl.bind("SUPER + CTRL + 1", function()
    local w = hl.get_active_workspace()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = 0 }))
end)
hl.bind("SUPER + CTRL + 2", function()
    local w = hl.get_active_workspace()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = 1 }))
end)
hl.bind("SUPER + CTRL + 3", function()
    local w = hl.get_active_workspace()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = 2 }))
end)
hl.bind("SUPER + CTRL + 4", function()
    local w = hl.get_active_workspace()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.workspace.move({ workspace = w.id, monitor = 3 }))
end)

-- === Workspace Management ===
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("dms ipc call workspace-rename open"))

-- === Mouse Wheel Navigation ===
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + CTRL + mouse_up", hl.dsp.window.move({ workspace = "e-1" }))

-- === Numbered Workspaces ===
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = 9 }))

-- === Move to Numbered Workspaces ===
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = 1, follow = false }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = 2, follow = false }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = 3, follow = false }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = 4, follow = false }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = 5, follow = false }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = 6, follow = false }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = 7, follow = false }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = 8, follow = false }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = 9, follow = false }))

-- === Column Management ===
hl.bind("SUPER + bracketleft", hl.dsp.layout("preselect l"))
hl.bind("SUPER + bracketright", hl.dsp.layout("preselect r"))

-- === Sizing & Layout ===
hl.bind("SUPER + J", hl.dsp.layout("togglesplit"))

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { description = "Move window" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { description = "Resize window" })

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
hl.bind(
    "SUPER + code:20",
    hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
    { description = "Expand window left" }
)
hl.bind(
    "SUPER + code:21",
    hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
    { description = "Shrink window left" }
)

-- === Manual Sizing ===
hl.bind("SUPER + minus", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * -10 / 100), y = 0, relative = true }))
end, { repeating = true })
hl.bind("SUPER + equal", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * 10 / 100), y = 0, relative = true }))
end, { repeating = true })
hl.bind("SUPER + SHIFT + minus", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * -10 / 100), relative = true }))
end, { repeating = true })
hl.bind("SUPER + SHIFT + equal", function()
    local w = hl.get_active_window()
    if not w then
        return
    end
    hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * 10 / 100), relative = true }))
end, { repeating = true })

-- === Screenshots ===
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("dms screenshot"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot full"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("dms screenshot window"))
hl.bind("Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/rofi-screenshot.bash"))

-- === System Controls ===
hl.bind("SUPER + SHIFT + P", hl.dsp.dpms({ action = "toggle" }), { locked = true })

-- === ... ===
hl.bind("SUPER + A", hl.dsp.exec_cmd("dms ipc call plugins toggle aiAssistant"))
hl.bind("CTRL + ALT + P", hl.dsp.exec_cmd("$HOME/.config/hypr/scripts/displays-reload.bash"), { locked = true })
