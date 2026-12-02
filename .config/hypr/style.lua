-- Styling, animations and whatever...

hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

local bg = "rgb(f9f9f9)"

local surface = "rgb(ededee)"

local fg = "rgb(383a42)"

local muted = "rgb(a0a1a7)"

local red = "rgb(d52753)"

local bright_red = "rgb(ff2e3f)"

local coral = "rgb(df631c)"

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 6,
        border_size = 2,
        layout = "dwindle",
        col = {
            active_border = "rgb(d52753)",
            inactive_border = "rgb(d8d8dc)",
        },
    },
})

hl.config({
    decoration = {
        rounding = 5,
    },
})
