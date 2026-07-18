local wezterm = require 'wezterm'
local config = wezterm.config_builder()

package.path = package.path
  .. ';' .. wezterm.config_dir .. '/?.lua'
  .. ';' .. wezterm.config_dir .. '/.wezterm-modules/?.lua'

config.default_domain = 'WSL:Ubuntu'

-- For powershell as default
-- config.default_prog = { 'powershell.exe', '-NoLogo' }


----------------------------------------------------------------------
-- WSL DOMAINS -- Overrides default_cwd so WSL tabs start in Linux
----------------------------------------------------------------------
local wsl_domains = wezterm.default_wsl_domains()
for _, dom in ipairs(wsl_domains) do
  if dom.name == 'WSL:Ubuntu' then
    dom.default_cwd = '/home/absterr'
  elseif dom.name == 'WSL:archlinux' then
    dom.default_cwd = '/home/absterr'
  end
end
config.wsl_domains = wsl_domains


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
-- Split config (Keybinds and appearance)
----------------------------------------------------------------------
require('appearance')(config)
require('keybinds')(config)


return config
