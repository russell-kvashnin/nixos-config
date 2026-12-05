hl.config({ animations = { enabled = true } })
hl.curve("smooth", { type = "bezier", points = { {0.4, 0.8}, {0.2, 1} } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.5, bezier = "smooth", style = "gnomed" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "smooth", style = "gnomed" })
hl.animation({ leaf = "windows", enabled = true, speed = 2, bezier = "smooth" })
hl.animation({ leaf = "fade", enabled = false, speed = 3.5, bezier = "smooth" })
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "smooth" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "default", style = "slide" })
