
-- Bluloco Light for vis
-- Terminal ANSI color version



local bright = {
    black   = "8",
        red     = "9",
            green   = "10",
                yellow  = "11",
                    blue    = "12",
                        magenta = "13",
                            cyan    = "14",
                                white   = "15"
                                }
local l = vis.lexers

-- Terminal colors
local bg        =  bright.white
local fg        = "black"
local comment   =  bright.black
local keyword   =  bright.blue
local func      = "green"
local property  = "yellow"
local string    =  bright.yellow
local number    =  bright.magenta
local constant  = "magenta"
local tag       = "blue"
local attribute = "yellow"
local type      = "red"
local operator  =  bright.blue

-- Default text
l.STYLE_DEFAULT = "fore:" .. fg .. ",back:" .. bg
l.STYLE_NOTHING = l.STYLE_DEFAULT

-- Syntax highlighting
l.STYLE_COMMENT = "fore:" .. comment
l.STYLE_IDENTIFIER = "fore:" .. fg
l.STYLE_KEYWORD = "fore:" .. keyword
l.STYLE_FUNCTION = "fore:" .. func
l.STYLE_DEFINITION = "fore:" .. func
l.STYLE_STRING = "fore:" .. string
l.STYLE_CHARACTER = "fore:" .. string
l.STYLE_NUMBER = "fore:" .. number
l.STYLE_CONSTANT = "fore:" .. constant
l.STYLE_VARIABLE = "fore:" .. fg
l.STYLE_PROPERTY = "fore:" .. property
l.STYLE_ATTRIBUTE = "fore:" .. attribute
l.STYLE_TYPE = "fore:" .. type
l.STYLE_CLASS = "fore:" .. type
l.STYLE_TAG = "fore:" .. tag
l.STYLE_OPERATOR = "fore:" .. operator
l.STYLE_PREPROCESSOR = "fore:" .. keyword
l.STYLE_REGEX = "fore:" .. constant
l.STYLE_LABEL = "fore:" .. attribute
l.STYLE_EMBEDDED = "fore:" .. property
l.STYLE_ERROR = "fore:" .. type

-- Markup
l.STYLE_HEADING = "fore:" .. tag
l.STYLE_BOLD = "fore:" .. fg
l.STYLE_ITALIC = "fore:" .. property
l.STYLE_LINK = "fore:" .. keyword
l.STYLE_REFERENCE = "fore:" .. constant
l.STYLE_CODE = "fore:" .. func
l.STYLE_LIST = "fore:" .. keyword
l.STYLE_HR = "fore:" .. comment

-- HTML / XML
l.STYLE_TAG_UNKNOWN = "fore:" .. tag
l.STYLE_TAG_SINGLE = "fore:" .. tag
l.STYLE_TAG_DOCTYPE = "fore:" .. tag
l.STYLE_ATTRIBUTE_UNKNOWN = "fore:" .. attribute
l.STYLE_CDATA = "fore:" .. comment

-- CSS
l.STYLE_PSEUDOCLASS = "fore:" .. constant
l.STYLE_PSEUDOELEMENT = "fore:" .. constant

