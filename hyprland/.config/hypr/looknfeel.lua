-- Change the default Omarchy look'n'feel.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
hl.config({
  general = {
    -- No gaps between windows or borders.
    gaps_in = 0,
    gaps_out = 0,
    border_size = 0,

    -- shortcut: windows+l to move to next layout (rotate through layouts)
    -- Three layouts: floating, scrolling, dwindle (tiling)
    -- dwindle (Tiling): Every window on the workspace remains visible at all times with zero overlap. The first window fills the screen, the second splits it in half, the third splits one of those halves again, and so on—shrinking windows down as more are added. Tiled windows do not display a titlebar.
    layout = "dwindle", -- tiles all windows on screen simultaneously
    -- floating: Windows open at their own size, overlap freely, and can be dragged and resized manually anywhere on the workspace. Every floating window gets a themed titlebar with minimize, maximize, tile, and close buttons.
    -- layout = "floating", -- overlap freely, can be dragged
    -- scrolling: Each new window opens as a column (roughly half the screen wide by default) right after the currently focused window, extending past the edge of the display. Moving focus off-screen smoothly slides the strip so windows stay at a readable width.
    --    `Super + Left/Right` moves focus one column at a time and scrolls the strip as needed;
    -- layout = "scrolling", -- new window opens as column
  },
})

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })
