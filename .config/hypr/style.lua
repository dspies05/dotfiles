-- Styling, animations and whatever...
local red = "rgb(c92a3b)"
local grey = "rgb(d8d8dc)"

local cursor_theme = "Bibata-Modern-Classic"

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 5,
        border_size = 2,
        layout = "dwindle",
        col = {
            active_border = red,
            inactive_border = grey, 
        },
    },
})

hl.config({
    decoration = {
        rounding = 5,
    },
})


hl.env("HYPRCURSOR_THEME", cursor_theme)
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_THEME", cursor_theme)
hl.env("XCURSOR_SIZE", "24")
