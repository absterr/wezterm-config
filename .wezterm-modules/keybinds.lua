local wezterm = require 'wezterm'
local act = wezterm.action

----------------------------------------------------------------------
-- KEYBINDINGS
----------------------------------------------------------------------

return function(config)
  local wsl_home_dirs = {
    ['WSL:Ubuntu'] = '/home/absterr',
    ['WSL:archlinux'] = '/home/absterr',
  }

  wezterm.on('new-tab-button-click', function(window, pane, button, default_action)
    if button == 'Right' then
      window:perform_action(act.ShowLauncherArgs { flags = 'LAUNCH_MENU_ITEMS' }, pane)
      return false
    end

    if button == 'Left' then
      local domain = pane:get_domain_name()
      local home = wsl_home_dirs[domain]
      if home then
        window:perform_action(
          act.SpawnCommandInNewTab {
            domain = { DomainName = domain },
            cwd = home,
          },
          pane
        )
        return false
      end
      -- Not a WSL pane (PowerShell/cmd) -- let default_action run as normal.
    end
  end)


  config.keys = {
    {
      key = 'Space',
      mods = 'CTRL|SHIFT',
      action = act.ShowLauncherArgs { flags = 'LAUNCH_MENU_ITEMS' },
    },

    -- Fuzzy domain switcher
    {
      key = '~',
      mods = 'CTRL|SHIFT',
      action = act.ShowLauncherArgs { flags = 'FUZZY|LAUNCH_MENU_ITEMS' },
    },

    -- Unix mux domain
    { key = 'u', mods = 'CTRL|SHIFT', action = act.AttachDomain 'unix' },

    -- Next / previous tab
    { key = 'Tab', mods = 'CTRL', action = act.ActivateTabRelative(1) },
    { key = 'Tab', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },

    -- New tab in the SAME domain/profile as the current pane
    {
      key = 'd',
      mods = 'CTRL|SHIFT',
      action = wezterm.action_callback(function(window, pane)
        local domain = pane:get_domain_name()
        local home = wsl_home_dirs[domain]
        if home then
          window:perform_action(
            act.SpawnCommandInNewTab {
              domain = { DomainName = domain },
              cwd = home,
            },
            pane
          )
        else
          window:perform_action(act.SpawnTab 'CurrentPaneDomain', pane)
        end
      end),
    },

    -- Profile shortcuts
    {
      key = 'phys:1',
      mods = 'CTRL|SHIFT',
      action = act.SpawnCommandInNewTab {
        args = { 'powershell.exe', '-NoLogo' },
        domain = { DomainName = 'local' },
      },
    },
    {
      key = 'phys:2',
      mods = 'CTRL|SHIFT',
      action = act.SpawnCommandInNewTab {
        args = { 'cmd.exe' },
        domain = { DomainName = 'local' },
      },
    },
    {
      key = 'phys:3',
      mods = 'CTRL|SHIFT',
      action = act.SpawnCommandInNewTab {
        domain = { DomainName = 'WSL:Ubuntu' },
        cwd = '/home/absterr',
      },
    },
    {
      key = 'phys:4',
      mods = 'CTRL|SHIFT',
      action = act.SpawnCommandInNewTab {
        domain = { DomainName = 'WSL:archlinux' },
        cwd = '/home/absterr',
      },
    },

    -- Panes
    {
      key = 'd',
      mods = 'ALT',
      action = wezterm.action_callback(function(window, pane)
        -- Terminal cells are roughly twice as tall as they are wide,
        local dim = pane:get_dimensions()
        local direction = 'Right'
        if dim.cols < dim.viewport_rows * 2 then
          direction = 'Down'
        end
        window:perform_action(
          act.SplitPane { direction = direction },
          pane
        )
      end),
    },

    -- Alt+/: explicit duplicate-down
    {
      key = '/',
      mods = 'ALT',
      action = act.SplitPane { direction = 'Down' },
    },

    -- Move focus between panes
    { key = 'UpArrow', mods = 'CTRL', action = act.ActivatePaneDirection 'Up' },
    { key = 'DownArrow', mods = 'CTRL', action = act.ActivatePaneDirection 'Down' },
    { key = 'LeftArrow', mods = 'CTRL', action = act.ActivatePaneDirection 'Left' },
    { key = 'RightArrow', mods = 'CTRL', action = act.ActivatePaneDirection 'Right' },

    -- Next tab (carried over Ctrl+L binding)
    -- Note: this overrides the shell's readline "clear screen" on Ctrl+L.
    --   { key = 'l', mods = 'CTRL', action = act.ActivateTabRelative(1) },
  }
end
