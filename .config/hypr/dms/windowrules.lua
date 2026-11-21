-- DMS Window Rules — managed by DankMaterialShell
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
hl.window_rule({ match = { class = "^com.danklinux.dms$" }, float = true })

-- My-rules
hl.window_rule({ match = { class = ".*", }, suppress_event = "maximize", })

hl.window_rule({ match = { class = "VirtualBox Machine", }, float = true, size = "(monitor_w*0.5) (monitor_h*0.5)", })
hl.window_rule({ match = { class = "^(VirtualBox Machine)$", }, float = false, })

hl.window_rule({ match = { class = "^(.*telegram.*)$", title = "^(Telegram).*", }, float = true, size = "(monitor_w*0.3) (monitor_h*0.3)", })
hl.window_rule({ match = { class = "^(blueman-manager)$", }, float = true, })
hl.window_rule({ match = { class = "^(firefox)$", title = "^(Picture-in-Picture)$", }, float = true, pin = true, })
hl.window_rule({ match = { class = "^(galculator)$", }, float = true, })
hl.window_rule({ match = { class = "^(gnome-calculator)$", }, float = true, })
hl.window_rule({ match = { class = "^(gnome-control-center)$", }, float = false, })
hl.window_rule({ match = { class = "^(nm-connection-editor)$", }, float = false, })
hl.window_rule({ match = { class = "^(org\\.gnome\\.)", }, rounding = 12, })
hl.window_rule({ match = { class = "^(org\\.gnome\\.Calculator)$", }, float = true, })
hl.window_rule({ match = { class = "^(org\\.gnome\\.Nautilus)$", }, float = true, })
hl.window_rule({ match = { class = "^(org\\.wezfurlong\\.wezterm)$", }, float = false, })
hl.window_rule({ match = { class = "^(pavucontrol)$", }, float = false, })
hl.window_rule({ match = { class = "^(xdg-desktop-portal)$", }, float = true, })
hl.window_rule({ match = { class = "^(zoom)$", }, float = true, })
hl.window_rule({ match = { class = "org.pulseaudio.pavucontrol", }, float = true, size = "(monitor_w*0.5) (monitor_h*0.5)", })
hl.window_rule({ match = { initial_title = "Guitar Pro 7", }, float = false, })
hl.window_rule({ match = { title = "Fireplace", }, float = true, center = true, })
hl.window_rule({ match = { title = "^(.*_floating.*)$", }, float = true, size = "(monitor_w*0.5) (monitor_h*0.5)", })
hl.window_rule({ match = { title = "^(Guitar Pro 7)$", }, no_initial_focus = true, })
hl.window_rule({ match = { title = "^(ueberzug_.*)$", }, no_initial_focus = true, opacity = "1.0 1.0", })
hl.window_rule({ match = { title = "^(ueberzugpp_.*)$", }, float = true, })
hl.window_rule({ match = { title = "^(ueberzugpp_.*)$", }, no_initial_focus = true, opacity = "1.0 1.0", })
hl.window_rule({ match = { title = "nwg-displays", }, float = true, size = "(monitor_w*0.5) (monitor_h*0.5)", })

-- hl.layer_rule({ match = { namespace = "match:namespace ^(quickshell)$" }, -- TODO: manual review — unmapped layer rule: "no_anim on" })
-- hl.layer_rule({ match = { namespace = "match:namespace ^dms:.*" }, -- TODO: manual review — unmapped layer rule: "no_anim on" })
