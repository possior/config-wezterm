local wezterm = require("wezterm")
local action = wezterm.action

local config = wezterm.config_builder()

local colors = {}
colors.ansi = {"#000F00", "#001F00", "#002F00", "#003F00", "#004F00", "#005F00", "#006F00", "#007F00"}
colors.brights = {"#008F00", "#009F00", "#00AF00", "#00BF00", "#00CF00", "#00DF00", "#00EF00", "#00FF00"}
colors.background = colors.ansi[1]
colors.foreground = colors.brights[8]

config.colors = colors

config.automatically_reload_config = true

config.font = wezterm.font_with_fallback({"Liberation Mono", "IPAexGothic", "Symbols Nerd Font Mono"})
config.wayland_window_background_blur = true
config.use_ime = true
config.window_background_opacity = 0.7

config.disable_default_key_bindings = true
config.keys = {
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

return config

-- CC0. NO RIGHTS RESERVED. USE AT YOUR OWN RISK, NO WARRANTY.
