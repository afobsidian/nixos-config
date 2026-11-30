-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

o.rebind("SUPER + SHIFT + E", "Omamail", "gtk-launch dev.huacnlee.omamail")
o.rebind("SUPER + SHIFT + ALT + E", "New email", "xdg-open mailto:")

-- nixarchy's own plugins (#766). The helper says so if one is turned off.
o.bind("SUPER + ALT + N", "Packages", "nixarchy-plugin nixarchy.pkg")
o.bind("SUPER + ALT + O", "Podman", "nixarchy-plugin nixarchy.podman")
o.bind("SUPER + ALT + P", "GitLab Pipelines", "nixarchy-plugin olafkfreund.gitlab-pipelines")
o.bind("SUPER + CTRL + ALT + P", "GitLab Pipelines keybindings", "python3 $HOME/.config/omarchy/plugins/olafkfreund.gitlab-pipelines/menu.py keys")
o.bind("SUPER + ALT + A", "GitHub Actions", "nixarchy-plugin olafkfreund.github-actions")
o.bind("SUPER + CTRL + ALT + A", "GitHub Actions keybindings", "python3 $HOME/.config/omarchy/plugins/olafkfreund.github-actions/menu.py keys")
o.bind("SUPER + ALT + H", "Herdr", "nixarchy-plugin nixarchy.herdr")
o.bind("SUPER + ALT + V", "MicroVMs", "nixarchy-plugin nixarchy.microvm")
o.bind("SUPER + ALT + D", "Distrobox", "nixarchy-plugin nixarchy.distrobox")
o.bind("SUPER + ALT + E", "Dev environments", "nixarchy-plugin nixarchy.devenv")
o.bind("SUPER + ALT + U", "Plugin browser", "nixarchy-plugin io.github.olafkfreund.nixarchy-plugin-browser")

-- ai-mirror's kill switch (#773): revoke agent control and release held keys.
o.bind("SUPER + SHIFT + ESCAPE", "ai-mirror: stop agent control", "ai-mirror control off")
