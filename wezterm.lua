-- Pull in the wezterm API
local wezterm = require("wezterm")
local mux = wezterm.mux

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where apply configuration changes.

wezterm.on("gui-startup", function()
	local tab, pane, window = mux.spawn_window({})
	window:gui_window():maximize()
end)

local gpus = wezterm.gui.enumerate_gpus()

config.webgpu_preferred_adapter = gpus[1]
config.front_end = "WebGpu"
config.max_fps = 165

-- Set font
-- config.font = wezterm.font("CaskaydiaMono Nerd Font Mono")
config.font = wezterm.font("FiraCode Nerd Font Mono")
config.font_size = 14

-- Set color scheme
config.color_scheme = "Catppuccin Mocha"
config.hide_tab_bar_if_only_one_tab = true
config.use_fancy_tab_bar = true
-- config.window_background_opacity = 0.6
config.window_close_confirmation = "NeverPrompt"
-- config.window_decorations = "RESIZE"

-- Set window size
config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

-- Set wsl
config.default_domain = "WSL:Arch"

wezterm.on("config-reloaded", function()
	-- Reload the theme.
	wezterm.reload_theme()
end)

return config
