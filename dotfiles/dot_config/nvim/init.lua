vim.g.debug_config = false

local function dbg(msg)
    if vim.g.debug_config then
        dbg(msg)
    end
end

dbg("config.set runned")

dbg("master.init runed")
require("config.init")
