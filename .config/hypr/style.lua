-- Styling, animations and whatever...

local red = "rgb(c92a3b)"
local grey = "rgb(d8d8dc)"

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
