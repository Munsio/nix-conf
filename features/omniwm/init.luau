--!strict
-- Mirrors features/niri.nix binds, with Mod = Option.
local wm = omniwm
local map = wm.keymap.set

map("Option+Return", wm.act.openApp("com.mitchellh.ghostty"))
map("Option+Q", wm.cmd.closeFocusedWindow())

map("Option+Left Arrow", wm.cmd.focus("left"))
map("Option+Right Arrow", wm.cmd.focus("right"))
map("Option+Up Arrow", wm.cmd.focus("up"))
map("Option+Down Arrow", wm.cmd.focus("down"))
map("Option+Shift+Left Arrow", wm.cmd.moveColumn("left"))
map("Option+Shift+Right Arrow", wm.cmd.moveColumn("right"))
map("Option+Shift+Up Arrow", wm.cmd.move("up"))
map("Option+Shift+Down Arrow", wm.cmd.move("down"))

for n = 1, 9 do
    map("Option+" .. n, wm.cmd.switchWorkspace(n))
    map("Option+Shift+" .. n, wm.cmd.moveColumnToWorkspace(n))
end

map("Control+Option+Up Arrow", wm.cmd.switchWorkspace("prev"))
map("Control+Option+Down Arrow", wm.cmd.switchWorkspace("next"))
map("Control+Option+Shift+Up Arrow", wm.cmd.moveColumnToWorkspace("up"))
map("Control+Option+Shift+Down Arrow", wm.cmd.moveColumnToWorkspace("down"))
-- OmniWM has no directional monitor focus; prev/next follows display order
map("Control+Option+Left Arrow", wm.cmd.focusMonitor("prev"))
map("Control+Option+Right Arrow", wm.cmd.focusMonitor("next"))
map("Control+Option+Shift+Left Arrow", wm.cmd.moveToMonitor("left"))
map("Control+Option+Shift+Right Arrow", wm.cmd.moveToMonitor("right"))

map("Option+R", wm.cmd.cycleSize("forward"))
map("Option+F", wm.cmd.toggleContainerFullPrimarySpan())
map("Option+Shift+F", wm.cmd.toggleFullscreen())
map("Option+V", wm.cmd.toggleFocusedWindowFloating())
map("Option+O", wm.cmd.toggleOverview())
map("Option+W", wm.cmd.toggleColumnTabbed())
-- Horizontal Niri move left/right consumes or expels across columns
map("Option+[", wm.cmd.move("left"))
map("Option+]", wm.cmd.move("right"))
