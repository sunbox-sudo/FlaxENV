vim.g.debug_config = false

_D.dbg = function (msg, level)
    if vim.g.debug_config then
        vim.notify(msg, level)
    end
end

dbg("config.set runned")

dbg("master.init runed")
require("config.init")
