local wezterm = require 'wezterm'

----------------------------------------------------------------------
-- APPEARANCE
----------------------------------------------------------------------

return function(config)
  wezterm.on("format-tab-title", function(tab)
    local pane = tab.active_pane
    local domain = pane.domain_name

    local domain_names = {
      ["WSL:Ubuntu"] = "Ubuntu",
      ["WSL:archlinux"] = "Archlinux",
    }

    if domain_names[domain] then
      return { { Text = " " .. domain_names[domain] .. " " } }
    end

    if domain == "local" then
      local proc = (pane.foreground_process_name or ""):lower()
      if proc:find("powershell") then
        return { { Text = " PowerShell " } }
      elseif proc:find("cmd%.exe") then
        return { { Text = " CMD " } }
      end
    end

    return { { Text = " " .. domain .. " " } }
  end)

  config.font_size = 10.0
  config.initial_cols = 130
  config.initial_rows = 32
  config.enable_scroll_bar = true
  config.window_close_confirmation = 'NeverPrompt'

  local profiles = {
    ["WSL:Ubuntu"] = {
      background_image = wezterm.home_dir .. '/Pictures/Wallpapers/senjumaru.jpg',
      color_scheme = 'Breath',
      brightness = 0.4,
    },
    ["WSL:archlinux"] = {
      background_image = wezterm.home_dir .. '/Pictures/Wallpapers/tatsumaki.png',
      color_scheme = 'Brogrammer (Gogh)',
      brightness = 0.4,
    },
    powershell = {
      color_scheme = 'Bim (Gogh)',
    },
    cmd = {
      color_scheme = 'Builtin Dark',
    },
  }

  wezterm.on('update-status', function(window, pane)
    local domain = pane:get_domain_name()
    local key = domain

    if domain == 'local' then
      local proc = (pane:get_foreground_process_name() or ''):lower()
      if proc:find('powershell') then
        key = 'powershell'
      elseif proc:find('cmd%.exe') then
        key = 'cmd'
      end
    end

    local profile = profiles[key] or {}
    local overrides = window:get_config_overrides() or {}

    local current_brightness = overrides.window_background_image_hsb
      and overrides.window_background_image_hsb.brightness

    if overrides.window_background_image == profile.background_image
      and overrides.color_scheme == profile.color_scheme
      and current_brightness == profile.brightness then
      return
    end

    overrides.window_background_image = profile.background_image
    overrides.color_scheme = profile.color_scheme
    overrides.window_background_image_hsb = profile.brightness
      and { brightness = profile.brightness }
      or nil

    window:set_config_overrides(overrides)
  end)

  config.window_decorations = 'INTEGRATED_BUTTONS|RESIZE' -- Hide the native OS titlebar
  config.integrated_title_button_alignment = 'Right'
end
