-- DMS Window Rules — managed by Dux Modular Shell
-- Do not edit manually; changes may be overwritten

-- DMS-RULE: id=dms_rule_0, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.)" }, rounding = 12 })

-- DMS-RULE: id=dms_rule_1, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.Calculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_2, name=
hl.window_rule({ match = { class = "^(gnome-calculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_3, name=
hl.window_rule({ match = { class = "^(galculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_4, name=
hl.window_rule({ match = { class = "^(blueman-manager)$" }, float = true })

-- DMS-RULE: id=dms_rule_5, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.Nautilus)$" }, float = true })

-- DMS-RULE: id=dms_rule_6, name=
hl.window_rule({ match = { class = "^(xdg-desktop-portal)$" }, float = true })

-- DMS-RULE: id=dms_rule_7, name=
hl.window_rule({ match = { class = "^(steam)$", title = "^(notificationtoasts)" }, no_focus = true, pin = true })

-- DMS-RULE: id=dms_rule_8, name=
hl.window_rule({ match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, float = true })

-- DMS-RULE: id=dms_rule_9, name=
hl.window_rule({ match = { class = "^(zoom)$" }, float = true })

-- DMS-RULE: id=dms_rule_10, name=
hl.window_rule({ match = { class = "^(vboard)$" }, float = true, pin = true })

-- DMS-RULE: id=dms-floating-windows, name=DMS Floating Windows
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, float = true })

-- DMS-RULE: id=dms_rule_12, name=
hl.window_rule({ match = { class = "VirtualBox Machine" }, float = true })

-- DMS-RULE: id=dms_rule_13, name=
hl.window_rule({ match = { class = "^(.*telegram.*)$", title = "^(Telegram).*" }, float = true })

-- DMS-RULE: id=dms_rule_14, name=
hl.window_rule({ match = { class = "^(blueman-manager)$" }, float = true })

-- DMS-RULE: id=dms_rule_15, name=
hl.window_rule({ match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$" }, float = true, pin = true })

-- DMS-RULE: id=dms_rule_16, name=
hl.window_rule({ match = { class = "^(galculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_17, name=
hl.window_rule({ match = { class = "^(gnome-calculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_18, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.)" }, rounding = 12 })

-- DMS-RULE: id=dms_rule_19, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.Calculator)$" }, float = true })

-- DMS-RULE: id=dms_rule_20, name=
hl.window_rule({ match = { class = "^(org\\.gnome\\.Nautilus)$" }, float = true })

-- DMS-RULE: id=dms_rule_21, name=
hl.window_rule({ match = { class = "^(xdg-desktop-portal)$" }, float = true })

-- DMS-RULE: id=dms_rule_22, name=
hl.window_rule({ match = { class = "^(zoom)$" }, float = true })

-- DMS-RULE: id=dms_rule_23, name=
hl.window_rule({ match = { class = "org.pulseaudio.pavucontrol" }, float = true })

-- DMS-RULE: id=dms_rule_24, name=
hl.window_rule({ match = { title = "Fireplace" }, float = true })

-- DMS-RULE: id=dms_rule_25, name=
hl.window_rule({ match = { title = "^(.*_floating.*)$" }, float = true, size = { "monitor_w * 0.6", "monitor_h * 0.7" } })

-- DMS-RULE: id=dms_rule_26, name=
hl.window_rule({ match = { title = "^(Guitar Pro 7)$" }, no_focus = true })

-- DMS-RULE: id=dms_rule_27, name=
hl.window_rule({ match = { title = "^(ueberzug_.*)$" }, no_focus = true })

-- DMS-RULE: id=dms_rule_28, name=
hl.window_rule({ match = { title = "^(ueberzugpp_.*)$" }, float = true })

-- DMS-RULE: id=dms_rule_29, name=
hl.window_rule({ match = { title = "^(ueberzugpp_.*)$" }, no_focus = true })

-- DMS-RULE: id=dms_rule_30, name=
hl.window_rule({ match = { title = "nwg-displays" }, float = true })

-- DMS-RULE: id=dms-window-opaque, name=DMS Window Opaque
hl.window_rule({ match = { class = "^(dev\\.duxlabs\\.shell|com\\.danklinux\\.dms)$" }, opaque = true })


