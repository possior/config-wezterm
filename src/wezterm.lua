local wezterm = require("wezterm")
local action = wezterm.action

local configuration = wezterm.config_builder()
local ansi_dark = {"#000000", "#006300", "#006F00", "#007B00", "#008700", "#009300", "#009F00", "#00AB00"}
local brights_dark = {"#000000", "#00B700", "#00C300", "#00CF00", "#00DB00", "#00E700", "#00F300", "#00FF00"}
local ansi_light = {"#FFFFFF", "#009C00", "#009000", "#008400", "#007800", "#006C00", "#006000", "#005400"}
local brights_light = {"#FFFFFF", "#004800", "#003C00", "#003000", "#002400", "#001800", "#000C00", "#000000"}
local ansi = ansi_dark
local brights = brights_dark

configuration.automatically_reload_config = true
configuration.colors = {}
configuration.colors.ansi = ansi
configuration.colors.background = ansi[1]
configuration.colors.brights = brights
configuration.colors.cursor_bg = brights[2]
configuration.colors.cursor_border = brights[2]
configuration.colors.cursor_fg = brights[1]
configuration.colors.foreground = ansi[8]
configuration.colors.selection_bg = brights[2]
configuration.colors.selection_fg = brights[1]
configuration.font = wezterm.font_with_fallback({"Liberation Mono", "IPAexGothic", "Symbols Nerd Font Mono"})
configuration.wayland_window_background_blur = true
configuration.use_ime = true
configuration.window_background_opacity = 0.7

configuration.disable_default_key_bindings = true
configuration.keys = {
    {key = "Tab", mods = "CTRL", action = action.ActivateTabRelative(1)},
    {key = "_", mods = "CTRL", action = action.DecreaseFontSize},
    {key = "-", mods = "CTRL", action = action.DecreaseFontSize},
    {key = "+", mods = "CTRL", action = action.IncreaseFontSize},
    {key = "=", mods = "CTRL", action = action.IncreaseFontSize},
    {key = "C", mods = "CTRL", action = action.SendKey({key = "C", mods = "CTRL"})},
    {key = "c", mods = "CTRL", action = action.SendKey({key = "c", mods = "CTRL"})},
    {key = "N", mods = "CTRL", action = action.SpawnTab("CurrentPaneDomain")},
    {key = "n", mods = "CTRL", action = action.SpawnTab("CurrentPaneDomain")},
    {key = "W", mods = "CTRL", action = action.CloseCurrentTab({confirm = true})},
    {key = "w", mods = "CTRL", action = action.CloseCurrentTab({confirm = true})},
    {key = "V", mods = "CTRL", action = action.SendKey({key = "V", mods = "CTRL"})},
    {key = "v", mods = "CTRL", action = action.SendKey({key = "v", mods = "CTRL"})},
    {key = "Tab", mods = "SHIFT|CTRL", action = action.ActivateTabRelative(-1)},
    {key = "_", mods = "SHIFT|CTRL", action = action.DecreaseFontSize},
    {key = "-", mods = "SHIFT|CTRL", action = action.DecreaseFontSize},
    {key = "+", mods = "SHIFT|CTRL", action = action.IncreaseFontSize},
    {key = "=", mods = "SHIFT|CTRL", action = action.IncreaseFontSize},
    {key = "C", mods = "SHIFT|CTRL", action = action.CopyTo("Clipboard")},
    {key = "c", mods = "SHIFT|CTRL", action = action.CopyTo("Clipboard")},
    {key = "N", mods = "SHIFT|CTRL", action = action.SpawnWindow},
    {key = "n", mods = "SHIFT|CTRL", action = action.SpawnWindow},
    {key = "W", mods = "SHIFT|CTRL", action = action.CloseCurrentTab({confirm = true})},
    {key = "w", mods = "SHIFT|CTRL", action = action.CloseCurrentTab({confirm = true})},
    {key = "V", mods = "SHIFT|CTRL", action = action.PasteFrom("Clipboard")},
    {key = "v", mods = "SHIFT|CTRL", action = action.PasteFrom("Clipboard")}
}

return configuration

-- CC0. NO RIGHTS RESERVED. USE AT YOUR OWN RISK, NO WARRANTY.
