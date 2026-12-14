-- Hyprland Configuration
-- https://wiki.hypr.land/Configuring/

-- ==================
-- MONITOR CONFIG
-- ==================
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "auto",
})

-- ==================
-- STARTUP APPS
-- ==================
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user start hyprland-session.target")
    hl.exec_cmd("otd-daemon")
    hl.exec_cmd("input-remapper-control --command autoload")
    hl.exec_cmd("hintsd")
    hl.exec_cmd("pidof clight || clight")
    hl.exec_cmd("powertop")
    hl.exec_cmd("wvkbd-mobintl -L 300 --hidden")
    hl.exec_cmd("xrdb -merge ~/.Xresources")
end)

-- ==================
-- ENVIROMENT VARS
-- ==================
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("XDG_SESSION_TYPE", "wayland")

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("AQ_DRM_DEVICES", "/dev/dri/card1:/dev/dri/card0")

-- Other envs
-- env = AQ_DRM_DEVICES,/dev/dri/card1:/dev/dri/card0
-- env = LIBVA_DRIVER_NAME,nvidia
-- env = GBM_BACKEND,nvidia-drm
-- env = __GLX_VENDOR_LIBRARY_NAME,nvidia
-- env = NVD_BACKEND,direct
-- env = AQ_NO_ATOMIC,1 # later try this

-- env = GDK_DPI_SCALE,1
-- env = GDK_SCALE,1.5
-- env = QT_AUTO_SCREEN_SCALE_FACTOR,1
-- env = QT_QPA_PLATFORM,wayland
-- env = QT_QPA_PLATFORM,wayland;xcb
-- env = QT_SCALE_FACTOR,1.5

-- ==================
-- CONFIG
-- ==================
hl.config({
    input = {
        kb_layout = "custom, ua",
        kb_variant = ",",
        kb_model = "",
        kb_options = "grp:alt_space_toggle", --č kurwa zařizen
        kb_rules = "",
        follow_mouse = 1,
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
        accel_profile = "flat",
        --force_no_accel=true
        touchpad = {
            natural_scroll = true,
        },
    },
    -- ==================
    -- GENERAL LAYOUT
    -- ==================
    general = {
        gaps_in = 4,
        gaps_out = 5,
        border_size = 2,
        layout = "dwindle",
    },
    -- ==================
    -- DECORATION
    -- ==================
    decoration = {
        rounding = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = false,
        },
        blur = {
            enabled = false,
        },
    },
    -- ==================
    -- ANIMATIONS
    -- ==================
    animations = {
        enabled = false,
    },
    -- ==================
    -- LAYOUTS
    -- ==================
    dwindle = {
        preserve_split = true,
    },
    master = {
        mfact = 0.5,
    },
    -- ==================
    -- MISC
    -- ==================
    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        always_follow_on_dnd = false,
        vrr = 0,
    },
    cursor = {
        inactive_timeout = 5,
        no_hardware_cursors = true,
        no_break_fs_vrr = true,
        use_cpu_buffer = true,
    },
    opengl = {
        nvidia_anti_flicker = true,
    },
    xwayland = {
        -- force_zero_scaling = true,
        use_nearest_neighbor = false,
    },
    debug = {
        disable_scale_checks = true,
        disable_logs = false,
    },
})
-- lid rule
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("~/.config/hypr/scripts/displays-lid-toggle.bash check"), { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("~/.config/hypr/scripts/displays-lid-toggle.bash check"), { locked = true })

-- ==================
-- SOURCING OTHER CONFIGS
-- ==================
require("dms.windowrules")
require("dms.colors")
require("dms.layout")
require("dms.cursor")
require("dms.binds")
require("dms.outputs")
