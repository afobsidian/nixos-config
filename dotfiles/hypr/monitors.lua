-- Let Hyprland pick the mode, position and scale for each display.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- Rotate this physical MSI monitor regardless of which port it uses.
hl.monitor({
  output = "desc:Microstep MSI MAG 275QF CE2M164600239",
  mode = "preferred",
  position = "auto",
  scale = "auto",
  transform = 3,
})

hl.env("GDK_SCALE", "1")
