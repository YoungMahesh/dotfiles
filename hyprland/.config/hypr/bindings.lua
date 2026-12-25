-- Replace SUPER + 1-9 with ALT + 1-9
for i = 1, 9 do
  hl.bind(
    "ALT + " .. i,
    hl.dsp.focus({ workspace = tostring(i) })
  )
end

-- Workspace 10: ALT + 0
hl.bind(
  "ALT + 0",
  hl.dsp.focus({ workspace = "10" })
)

-- Move focused window using ALT + SHIFT + 1-9
for i = 1, 9 do
  o.bind(
    "ALT + SHIFT + " .. i,
    "Move window to workspace " .. i,
    hl.dsp.window.move({ workspace = tostring(i) })
  )
end

-- Move focused window to workspace 10
o.bind(
  "ALT + SHIFT + 0",
  "Move window to workspace 10",
  hl.dsp.window.move({ workspace = "10" })
)

-- Workspace 1: focus + start kitty with the saved session
o.bind(
  "ALT + 1",
  "Workspace 1 + kitty",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws1_open_kitty.sh")
)

-- Chrome shortcuts
o.bind(
  "ALT + 2",
  "Launch Chrome if not open on workspace 2",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws2_open_chrome.sh")
)

o.bind(
  "ALT + 3",
  "Workspace 3 + Chrome Default",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws3_open_chrome.sh")
)

o.bind(
  "ALT + 4",
  "Workspace 4 + Chrome Profile-2",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws4_open_chrome.sh")
)

o.bind(
  "ALT + 8",
  "Launch ChatGPT in chrome",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws8_open_chatgpt.sh")
)

o.bind(
  "ALT + 9",
  "Workspace 9 + Zed",
  hl.dsp.exec_cmd("~/.config/hypr/scripts/ws9_open_documentation.sh")
)

-- close active window
hl.bind("ALT + Q", hl.dsp.window.close())

o.bind("ALT + F", "Omarchy menu", "omarchy-menu toggle root")


-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- ------move forward and backward to windows within same workspace ------
hl.unbind("ALT + TAB")
hl.unbind("ALT + SHIFT + TAB")
-- if you want to execute it through terminal, you can use:
-- hyprctl dispatch 'hl.dsp.window.cycle_next({ next = true, tiled = true })'
hl.bind("ALT + Tab",
  hl.dsp.window.cycle_next({ next = true, tiled = true })
)
hl.bind("ALT + SHIFT + Tab",
  hl.dsp.window.cycle_next({ next = false, tiled = true })
)

-- Toggle between Fullscreen (single window) and Tiled (all windows visible)
hl.bind("ALT + m", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

-- ----------------- dictation --------------------------
-- Whispr Flow (subscription-based, processing: cloud)
-- launch app through CLI: wispr-flow
-- dictation keymap: ctrl+space(hold or double-tap)

-- VoxType (free, processing: local-hardware)
-- if you get error: Error: Voxtype daemon is not running, then use:
-- systemctl --user restart voxtype
-- automatically start Voxtype whenever you log in
-- systemctl --user enable --now voxtype
-- systemctl --user is-enabled voxtype
-- o.bind("CTRL+0", "Toggle dictation", "voxtype record toggle")

-- ----------------- disable defaults --------------------------
-- Minimize window to the dock
-- Disable reason: not-needed
hl.unbind("SUPER", "M")

-- default Right Alt dictation
-- using 'wispr-flow' dictation
hl.unbind("ALT + Alt_R")
