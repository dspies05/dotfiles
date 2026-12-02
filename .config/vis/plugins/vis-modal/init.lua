--[[

	modal
	the status line colorizer for vis

]]

require('vis')

local M = {}

local MODAL_STYLE = 51
local MODAL_STYLE_INVERTED = 52

local MODES = {
	[vis.modes.NORMAL] = ' NORMAL ',
	[vis.modes.INSERT] = ' INSERT ',
	[vis.modes.VISUAL] = ' VISUAL ',
	[vis.modes.REPLACE] = ' REPLACE ',
	[vis.modes.VISUAL_LINE] = ' VISUAL_LINE ',
	[vis.modes.OPERATOR_PENDING] = ' OPERATOR_PENDING ',
}
M.MODES = MODES


local STYLES = {
	[vis.modes.NORMAL] = {
		REGULAR = 'fore:#23974A,back:#F9F9F9',
	},
	[vis.modes.INSERT] = {
		REGULAR = 'fore:#D52753,back:#F9F9F9',
	},
	[vis.modes.VISUAL] = {
		REGULAR = 'fore:#823FF1,back:#F9F9F9',
	},
	[vis.modes.REPLACE] = {
		REGULAR = 'fore:#275FE4,back:#F9F9F9',
	},
	[vis.modes.VISUAL_LINE] = {
		REGULAR = 'fore:#823FF1,back:#F9F9F9',
	},
	[vis.modes.OPERATOR_PENDING] = {
		REGULAR = 'fore:#0098DD,back:#F9F9F9',
	},
	UNFOCUSED = {
		REGULAR = 'fore:black:back:#F9F9F9',
	},
}
M.STYLES = STYLES

vis.events.subscribe(vis.events.WIN_STATUS, function(win)
	local modified = ''
	if win.file.modified then modified = ' *' end
	local filename = ' [NO NAME]'..modified..' '
	if win.file.name then filename = ' '..win.file.name..modified..' ' end
	local vmode = MODES[vis.mode]
	local recording = ''
	if vis.recording then
		recording = ' @ RECORDING'
	end
	status_left = vmode..filename..recording

	cursors = 0
	for _ in win:selections_iterator() do cursors = cursors+1 end
	selection_size = "SELECTION_SIZE: "..
		win.selection.range.finish - win.selection.range.start
	cursor_amount = "CURSORS: "..cursors
	cursor_pos = win.selection.line..":"..win.selection.col
	status_right = selection_size.." | "..cursor_amount.." | "..cursor_pos

	win:status(status_left, status_right)

	for win in vis:windows() do
		if win == vis.win then
			win:style_define(MODAL_STYLE,						STYLES[vis.mode].REGULAR)
		else
			win:style_define(MODAL_STYLE,						STYLES.UNFOCUSED.REGULAR)
		end
	end

	for i=0,win.width do
		win:style_pos(MODAL_STYLE, i, win.height - 1)
	end
end)


return M
