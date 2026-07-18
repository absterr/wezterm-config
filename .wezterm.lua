local wezterm = require 'wezterm'
local config = wezterm.config_builder()

package.path = package.path
  .. ';' .. wezterm.config_dir .. '/?.lua'
  .. ';' .. wezterm.config_dir .. '/.wezterm-modules/?.lua'

config.default_domain = 'WSL:Ubuntu'

-- For powershell as default
-- config.default_prog = { 'powershell.exe', '-NoLogo' }


----------------------------------------------------------------------
-- LAUNCHER MENU ENTRIES
----------------------------------------------------------------------

config.launch_menu = {
  {
    label = 'PowerShell',
    args = { 'powershell.exe', '-NoLogo' },
    domain = { DomainName = 'local' },
  },
  {
    label = 'Command Prompt',
    args = { 'cmd.exe' },
    domain = { DomainName = 'local' },
  },
  {
    label = 'Ubuntu',
    domain = { DomainName = 'WSL:Ubuntu' },
    cwd = '/home/absterr',
  },
  {
    label = 'Archlinux',
    domain = { DomainName = 'WSL:archlinux' },
    cwd = '/home/absterr',
  },
}

----------------------------------------------------------------------
-- SPLIT CONFIG (keybinds and appearance)
----------------------------------------------------------------------

require('appearance')(config)
require('keybinds')(config)


return config
