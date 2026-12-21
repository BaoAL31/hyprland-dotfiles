
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --
-- HYPRLAND CONFIG.                                        --
-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --

-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- Auto-detect: picks the preferred mode on whichever output is connected.
-- (The machine this was copied from hardcodes its 1440p desktop panel:
--   output = "HDMI-A-1", mode = "2560x1440@144")
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "fuzzel"
local menuToggle  = "pgrep -x fuzzel >/dev/null && pkill -x fuzzel || fuzzel"


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function () 
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

hl.on("hyprland.start", function ()
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("waybar")
  hl.exec_cmd("fcitx5 -d -r")
  hl.exec_cmd("blueman-applet")
  -- hl.exec_cmd("kitty --class herdr -e herdr") -- optional: personal agent multiplexer, uncomment if you use herdr
  hl.exec_cmd("firefox")
  hl.exec_cmd("steam")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("EDITOR", "vim")
hl.env("STEAM_FORCE_DESKTOPUI_SCALING", "1.2")
hl.env("GTK_IM_MODULE", "fcitx")
hl.env("QT_IM_MODULE", "fcitx")
hl.env("XMODIFIERS", "@im=fcitx")
hl.env("SDL_IM_MODULE", "fcitx")
hl.env("GLFW_IM_MODULE", "fcitx")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 0,
        gaps_out = 0,

        border_size = 2,

        col = {
            active_border   = "rgba(ffffffff)",
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 1,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

-- Default springs
hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, dampening = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "workspaces",    enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true,  speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true,  speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

-- Fuzzel is a layer surface: disable only its open/close animation so it
-- just appears. Everything else keeps its normal animation.
hl.animation({ leaf = "layersIn",      enabled = false })
hl.animation({ leaf = "layersOut",     enabled = false })
hl.animation({ leaf = "fadeLayersIn",  enabled = false })
hl.animation({ leaf = "fadeLayersOut", enabled = false })

-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- Scraper/automation browsers ONLY (cloakbrowser launches with
-- --class=scraper-chromium): tiled on workspace 9, no focus steal, never
-- floating. The user's normal browser is NOT matched.
hl.window_rule({
    name = "scraper-browsers",
    match = { class = "^scraper-chromium$" },
    float = false,
    workspace = "9 silent",
    no_initial_focus = true,
})

-- agent-web: the shared browser daemon used by coding agents. It must stay
-- headed for Cloudflare, but it belongs on WS9 with the other automation
-- browsers (never stealing focus from the active terminal). Tiled.
hl.window_rule({
    name = "agent-web-browsers",
    match = { class = "^agent-web-browser$" },
    float = false,
    workspace = "9 silent",
    no_initial_focus = true,
})

-- CS2 / gamescope POV renders: parked on vdesktop 9, never steal focus.
-- gamescope is the top-level window on Linux (CS2 runs nested inside it).
-- Keep it tiled (float=false), never floating. render_unfocused is required:
-- silent WS9 otherwise stops presenting and startmovie writes zero TGA frames.
hl.window_rule({
    name = "cs2-renders",
    match = { class = "^(cs2|cs2-.*|Counter-Strike.*|hl2_linux|gamescope)$" },
    float = false,
    workspace = "9 silent",
    no_initial_focus = true,
    fullscreen = true,
    render_unfocused = true,
})

-- Anything Wine launches (RPG Maker MV/MZ, Wolf, Godot, Unity games) is born on
-- vdesktop 9 and never takes focus. Wine sets the window class to the exe name,
-- so "\\.exe$" catches the games without touching native apps.
-- render_unfocused matters: a workspace nobody is looking at does not present,
-- and a hidden game then sits on a frozen blank frame until you focus it.
hl.window_rule({
    name = "wine-games",
    match = { class = [[(exe$|^wine)]] },
    workspace = "9 silent",
    no_initial_focus = true,
    render_unfocused = true,
})

-- Roblox Studio / installer under Wine (Grapejuice): keep it on WS9, never
-- steal focus. The generic wine-games rule above did not catch
-- "robloxstudioinstaller.exe", so match the name explicitly.
hl.window_rule({
    name = "roblox-wine",
    match = { class = ".*[Rr]oblox.*" },
    workspace = "9 silent",
    no_initial_focus = true,
    render_unfocused = true,
    -- Studio/Qt under Wine restores its own saved floating geometry
    -- (1280x891) on every launch. User wants everything TILED: no floating,
    -- no fullscreen/maximize covering the workspace. float=false tiles it
    -- (verified live: renders correctly at tile size on a healthy instance).
    float = false,
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    cursor = {
        inactive_timeout = 1,
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,     -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true,  -- If true disables the random hyprland logo / anime girl background. :(
        disable_splash_rendering = true,
        disable_watchdog_warning = true, -- No warning for launching without start-hyprland
        background_color        = "rgba(000000ff)",
        -- 0 = "ignore": a tiled window requesting focus does not replace a
        -- fullscreen/maximized window (new window gets NO_INITIAL_FOCUS).
        -- This natively protects TRUE fullscreen. Maximized (SUPER+F) is
        -- carved out by the Lua hook below: it keeps native behaviour
        -- (new tile exits maximize and tiles normally).
        on_focus_under_fullscreen = 0,
        -- gamescope POV renders sit on WS9 with render_unfocused; default 15fps
        -- starves startmovie. Cap at Hyprland's max (120): CSDM host_framerate
        -- is the *content* fps, but wall-clock must run faster for 1.5x capture
        -- (e.g. 90Hz wall-clock → 60fps content finishes in 2/3 the time).
        render_unfocused_fps    = 120,
    },
})

-- Maximized carve-out: native on_focus_under_fullscreen=0 protects BOTH
-- true fullscreen (mode 2) and maximized (mode 1) from new-window focus.
-- True fullscreen keeps that protection (new tiles open in the
-- background, fullscreen persists until manually toggled off). Maximized
-- (SUPER+F) must NOT inherit it: a new tile should exit maximize and
-- tile normally. Un-maximize at open_early (before native focus
-- handling) so the native code then sees no fullscreen window and
-- focuses the new tile as usual.
hl.on("window.open_early", function(win)
    local ws = win.workspace
    if not ws then return end
    local fs = ws.fullscreen_window
    if fs and fs ~= win and fs.fullscreen == 1 and not win.floating then
        hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset", window = fs }))
    end
end)


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        accel_profile = "flat",
        force_no_accel = true,

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- 3-finger up/down for volume
local volume_gesture = function(change) hl.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ " .. math.abs(change) .. "%" .. (change < 0 and "-" or "+")) end
hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
        start = function(e) volume_gesture(-0.25 * e.delta.y) end,
        update = function(e) volume_gesture(-0.25 * e.delta.y) end,
    },
})

-- No per-device overrides: the old epic-mouse-v1 rule is no longer used.


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local clipboard = "cliphist list | fuzzel --dmenu --with-nth=2 | cliphist decode | wl-copy"

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
-- SUPER+C gracefully closes the focused window only (close handshake).
-- Other windows of the same app stay open; the app exits only when its last
-- window closes. (Was window.kill(): SIGKILLed the whole process, which for
-- single-process apps like Firefox took down every window on every workspace.)
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
-- SUPER+SHIFT+V (toggle floating) removed: everything is always tiled.
-- Clipboard history: SUPER+V (Windows-style) opens cliphist via Fuzzel.
-- Paste itself is just Ctrl+V in kitty. Fuzzel shows only the preview column
-- but outputs the full ID+preview line that cliphist decode needs.
-- CTRL+SHIFT+V deliberately unbound: it used to duplicate SUPER+V.
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(clipboard))
hl.bind("ALT + Z", hl.dsp.exec_cmd("fcitx5-remote -t"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("pkill -USR1 waybar"))
-- mode "maximized" = cropped/maximize state; mode "fullscreen" = true fullscreen.
-- SUPER+F is the cropped/maximize state; SUPER+SHIFT+F is true fullscreen.
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))

-- Tap SUPER alone to toggle Fuzzel (fires on release, so SUPER + D / R and
-- other combos don't trigger it). pgrep guard avoids stacking fuzzel windows.
hl.bind("SUPER + Super_L", hl.dsp.exec_cmd(menuToggle), { release = true })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Classic Alt+Tab window cycling.
hl.bind("ALT + Tab", hl.dsp.window.cycle_next())

-- Move windows with mainMod + SHIFT + arrow keys
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Resize windows with mainMod + ALT + arrow keys (40px steps, hold to repeat)
hl.bind(mainMod .. " + ALT + left",  hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + right", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + up",    hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + down",  hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })
hl.bind(mainMod .. " + Page_Up",   hl.dsp.exec_cmd("~/.local/bin/brightness-step 5"), { repeating = true })
hl.bind(mainMod .. " + Page_Down", hl.dsp.exec_cmd("~/.local/bin/brightness-step -5"), { repeating = true })

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

hl.bind("CTRL + SUPER + left",  hl.dsp.focus({ workspace = "e-1" }))
hl.bind("CTRL + SUPER + right", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("CTRL + SHIFT + SUPER + left",  hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("CTRL + SHIFT + SUPER + right", hl.dsp.window.move({ workspace = "e+1" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + ALT + S",   hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -o \"$HOME/Pictures/Screenshots\""))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("~/.local/bin/brightness-step 5"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("~/.local/bin/brightness-step -5"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

-- Everything is a tile: override float requests from apps and from the
-- dialogs they spawn. No window rule sets float = true anywhere.
hl.window_rule({
    name  = "tile-everything",
    match = { class = ".*" },

    float = false,
})

hl.window_rule({
    name  = "tile-everything-title",
    match = { title = ".*" },

    float = false,
})

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    name  = "herdr-workspace-2",
    match = { class = "^herdr$" },
    workspace = "2",
})

hl.window_rule({
    name  = "steam-workspace-3",
    match = { class = "^steam$" },
    workspace = "3 silent",
    no_initial_focus = true,
})

-- All Steam game windows (steam_app_<appid>) join the Steam client on vdesktop 3.
-- "silent" keeps a launching game from stealing focus.
-- float = false keeps SUPER+F cropping -> tiled instead of -> floating.
hl.window_rule({
    name  = "steam-games-workspace-3",
    match = { class = "^steam_app_[0-9]+$" },
    workspace = "3 silent",
    float = false,
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule: tiled, never floating.
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    float = false,
})

-- Hide the SwiftDemoUI voice-indexer Proton window: the CS2 POV render
-- pipeline spawns swift-demo-voice-indexer.exe repeatedly, and each run pops
-- an empty Proton window for ~1s. Send it to a silent special workspace so
-- it never flashes on screen. The indexer still runs normally.
hl.window_rule({
    name  = "hide-swift-voice-indexer",
    match = { class = "^steam_proton$", title = ".*swift-demo-voice-indexer.*" },

    workspace = "special:swiftindex silent",
    no_focus   = true,
})
