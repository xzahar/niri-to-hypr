-- ────────────── Hyprland 0.57.0 Configuration (Lua) ──────────────
-- Единый конфиг, перенесённый из Niri

local mainMod = "SUPER"

------------------
---- MONITORS ----
------------------
-- Выполни `hyprctl monitors`, чтобы узнать точные имена мониторов.
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})

-- hl.monitor({
--     output   = "DP-1",
--     mode     = "2560x1440@359.979",
--     position = "auto",
--     scale    = 1,
-- })


-------------------
---- AUTOSTART ----
-------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia")
    hl.exec_cmd("~/Downloads/TgWsProxy_linux_amd64")
    hl.exec_cmd("hyprctl setcursor capitaine-cursors 25")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")

hl.env("XCURSOR_THEME", "capitaine-cursors")
hl.env("XCURSOR_SIZE", "25")
hl.env("HYPRCURSOR_THEME", "capitaine-cursors")
hl.env("HYPRCURSOR_SIZE", "25")


-----------------------
---- LOOK AND FEEL ----
-----------------------
hl.config({
    general = {
        -- В Hyprland gaps_in применяется с каждой стороны окна (итоговый зазор = 2 * gaps_in)
        gaps_in     = 5,
        gaps_out    = 9,
        border_size = 1,

        col = {
            active_border   = "rgb(c4b28a)",
            inactive_border = "rgb(1f1f28)",
        },

        -- Встроенный scrolling-лейаут (аналог Niri). Можно поменять на "dwindle".
        layout = "scrolling",
    },

    group = {
        col = {
            border_active   = "rgb(c4b28a)",
            border_inactive = "rgb(1f1f28)",
        },
        groupbar = {
            col = {
                active   = "rgb(c4b28a)",
                inactive = "rgb(504b45)",
            },
        },
    },

    decoration = {
        rounding = 0,

        blur = {
            enabled = true,
            size    = 6,
            passes  = 2,
        },
    },

    scrolling = {
        fullscreen_on_one_column = true,
        column_width             = 0.95,
        focus_fit_method         = 1, -- 0 = center, 1 = fit (аналог on-overflow)
    },

    animations = {
        enabled = true,
    },

    input = {
        kb_layout          = "us, ru",
        kb_options         = "grp:alt_shift_toggle, caps:escape",
        numlock_by_default = true,

        follow_mouse = 1,

        -- Чтобы отключить акселерацию мыши, раскомментируй:
        -- accel_profile = "flat",
        -- sensitivity   = 0.0,

        touchpad = {
            tap_to_click   = true,
            natural_scroll = true,
        },
    },

    binds = {
        workspace_back_and_forth = true,
    },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        focus_on_activate        = true,
        mouse_move_enables_dpms  = true,
        key_press_enables_dpms   = true,
    },
})


--------------------
---- ANIMATIONS ----
--------------------
hl.curve("easeOutQuad",  { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
hl.curve("easeOutCubic", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })
hl.curve("snappySpring", { type = "spring", mass = 1, stiffness = 800, damping = 56 })

hl.animation({ leaf = "global",      enabled = true, speed = 2.0, bezier = "easeOutQuad" })
hl.animation({ leaf = "windows",     enabled = true, speed = 2.0, bezier = "easeOutQuad" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2.0, bezier = "easeOutCubic", style = "popin 85%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2.0, spring = "snappySpring" })
hl.animation({ leaf = "border",      enabled = true, speed = 3.0, bezier = "easeOutQuad" })
hl.animation({ leaf = "fade",        enabled = true, speed = 2.0, bezier = "easeOutQuad" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 2.0, spring = "snappySpring", style = "slide" })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------
-- Workspace 1
hl.window_rule({
    name      = "kitty-ws1",
    match     = { class = "^(kitty)$" },
    workspace = 1,
})

-- Workspace 2
hl.window_rule({
    name      = "browsers-ws2",
    match     = { class = "^(firefox|zen|zen-browser)$" },
    workspace = 2,
    maximize  = true,
})

-- Workspace 3
hl.window_rule({
    name      = "happ-ws3",
    match     = { class = "^(Happ)$" },
    workspace = 3,
})

-- Workspace 4
hl.window_rule({
    name      = "comm-notes-ws4",
    match     = { class = "^(telegram|org\\.telegram\\.desktop|org\\.mozilla\\.Thunderbird|md\\.obsidian\\.Obsidian|ONLYOFFICE)$" },
    workspace = 4,
    maximize  = true,
})

-- Workspace 5
hl.window_rule({
    name      = "steam-ws5",
    match     = { class = "^(steam)$" },
    workspace = 5,
    maximize  = true,
})

-- Layer rules (Noctalia wallpaper)
hl.layer_rule({
    name    = "noctalia-wallpaper-noanim",
    match   = { namespace = "^noctalia-wallpaper.*" },
    no_anim = true,
})


---------------------
---- KEYBINDINGS ----
---------------------
-- Applications & Noctalia
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + Space",     hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + S",         hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
hl.bind(mainMod .. " + Comma",     hl.dsp.exec_cmd("noctalia msg settings-toggle"))
hl.bind("ALT + Tab",               hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd("thunar"))

-- Media Controls (работают и на экране блокировки)
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("noctalia msg volume-up"),       { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("noctalia msg volume-down"),     { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("noctalia msg volume-mute"),     { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("noctalia msg brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"), { locked = true, repeating = true })

-- Window Movement and Focus
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + H",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + L",     hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + K",     hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + J",     hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + H",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + L",     hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + K",     hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CTRL + J",     hl.dsp.window.move({ direction = "down" }))

-- Monitors
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.focus({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.focus({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.focus({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.focus({ monitor = "d" }))

hl.bind(mainMod .. " + SHIFT + CTRL + left",  hl.dsp.window.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "r" }))
hl.bind(mainMod .. " + SHIFT + CTRL + up",    hl.dsp.window.move({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + CTRL + down",  hl.dsp.window.move({ monitor = "d" }))

-- Workspace Switching
hl.bind(mainMod .. " + mouse_down",        hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",          hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + mouse_down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + mouse_up",   hl.dsp.window.move({ workspace = "e-1" }))

for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,          hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Layout Controls & Modes
hl.bind(mainMod .. " + CTRL + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + C",        hl.dsp.layout("center"))
hl.bind(mainMod .. " + T",        hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",        hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + W",        hl.dsp.group.toggle())

hl.bind(mainMod .. " + minus",         hl.dsp.layout("colresize -0.05"), { repeating = true })
hl.bind(mainMod .. " + equal",         hl.dsp.layout("colresize +0.05"), { repeating = true })
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.window.resize({ x = "0", y = "-5%", relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.window.resize({ x = "0", y = "5%", relative = true }),  { repeating = true })

-- Перетаскивание и ресайз мышью
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots (требуется hyprshot)
hl.bind("CTRL + SHIFT + 1", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("CTRL + SHIFT + 2", hl.dsp.exec_cmd("hyprshot -m output"))
hl.bind("CTRL + SHIFT + 3", hl.dsp.exec_cmd("hyprshot -m window"))

-- Exit / Power
hl.bind("CTRL + ALT + Delete",   hl.dsp.exit())
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("sleep 0.5 && hyprctl dispatch 'hl.dsp.dpms({ action = \"off\" })'"))
