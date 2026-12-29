--!strict
-- AeroSpace keybindings ported to OmniWM.
--
-- Chords that replace an OmniWM default are rebound in settings.luau (hotkeys),
-- so the Settings window and this script never fight over the same chord:
--   Option+Tab              workspace back-and-forth (focusPrevious -> Control+Option+Tab)
--   Option+Slash            toggle Niri <-> Dwindle  (was Option+Shift+L)
--   Option+Comma            toggle tabbed column     (was Option+T; cycleSizeBackward unassigned)
--   Control+Option+F        toggle floating          (expandContainer... unassigned)
--   Option+1..6 / +Shift    switch / move to workspace (OmniWM defaults)
--   Option+Shift+Arrows     consume/expel, ~ AeroSpace join-with (OmniWM default)
-- Everything below adds chords that OmniWM leaves free.

local wm = omniwm

-- alt-h/j/k/l: focus
wm.keymap.set("Option+H", wm.cmd.focus("left"), { label = "Focus left" })
wm.keymap.set("Option+J", wm.cmd.focus("down"), { label = "Focus down" })
wm.keymap.set("Option+K", wm.cmd.focus("up"), { label = "Focus up" })
wm.keymap.set("Option+L", wm.cmd.focus("right"), { label = "Focus right" })

-- alt-shift-h/l: move the column; alt-shift-j/k: reorder inside the column
wm.keymap.set("Option+Shift+H", wm.cmd.moveColumn("left"), { label = "Move column left" })
wm.keymap.set("Option+Shift+L", wm.cmd.moveColumn("right"), { label = "Move column right" })
wm.keymap.set("Option+Shift+J", wm.cmd.move("down"), { label = "Move window down" })
wm.keymap.set("Option+Shift+K", wm.cmd.move("up"), { label = "Move window up" })

-- alt-ctrl-shift-f: fullscreen
wm.keymap.set("Control+Option+Shift+F", wm.cmd.toggleFullscreen(), { label = "Toggle fullscreen" })

-- alt-shift-minus/equal: resize smart -50/+50
local function resizeSmart(delta: "shrink" | "grow"): ConfigFunction
    return function(ctx: ConfigContext)
        if ctx.layout == "dwindle" then
            wm.dispatch(wm.cmd.resizeFocused(delta))
        else
            wm.dispatch(wm.cmd.setContainerPrimarySpan(if delta == "grow" then "+50" else "-50"))
        end
    end
end
wm.keymap.set("Option+Shift+Minus", resizeSmart("shrink"), { label = "Shrink by 50" })
wm.keymap.set("Option+Shift+Equal", resizeSmart("grow"), { label = "Grow by 50" })

-- alt-shift-tab: move-workspace-to-monitor --wrap-around next
wm.keymap.set("Option+Shift+Tab", function(ctx: ConfigContext)
    local monitors = ctx.monitors
    local workspace = ctx.workspace
    if not monitors or #monitors < 2 or not workspace then
        return
    end
    local current: number? = nil
    for index, monitor in monitors do
        if monitor.current then
            current = index
            break
        end
    end
    if not current then
        return
    end
    local target = current % #monitors + 1
    local from = monitors[current].frame
    local to = monitors[target].frame
    local direction: "left" | "right" | "up" | "down" = if target > current then "right" else "left"
    if from and to and math.abs(to.y - from.y) > math.abs(to.x - from.x) then
        direction = if to.y > from.y then "up" else "down"
    end
    -- Monitors are listed left to right, so wrapping back to the first one
    -- crosses every display in between.
    for _ = 1, math.abs(target - current) do
        wm.dispatch("workspace", "move-to-monitor", workspace, direction, { force = true })
    end
end, { label = "Move workspace to next monitor", reads = { "monitors", "details", "frames" } })

-- alt-shift-semicolon: service mode (one shot, Escape leaves it)
local service = wm.keymap.mode("service", { oneShot = true })
wm.keymap.set("Option+Shift+Semicolon", service, { label = "Service mode" })
wm.keymap.set("R", wm.cmd.balanceSizes(), { mode = "service", label = "Reset layout" })
wm.keymap.set("F", wm.cmd.toggleFocusedWindowFloating(), { mode = "service", label = "Toggle floating" })
wm.keymap.set("Delete", function(ctx: ConfigContext)
    local focused = ctx.windowId
    if not focused then
        return
    end
    for _, window in ctx.workspaceWindows or {} do
        if window.id ~= focused and not window.minimized then
            wm.dispatch("window", "close", window.id)
        end
    end
end, { mode = "service", label = "Close other windows", reads = { "workspaceWindows" } })
