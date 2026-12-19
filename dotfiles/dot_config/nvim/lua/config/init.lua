vim.notify("config.init runned")

require("config.set")
require("config.remap")
require("config.lazy")

-- ts (tabstop)
-- Uses https://github.com/bahamas10/tabstop for change tabstops.
local indent_file = vim.fn.expand("~/.vimrc.indent")
if vim.fn.filereadable(indent_file) == 1 then
  vim.cmd("source " .. indent_file)
end

