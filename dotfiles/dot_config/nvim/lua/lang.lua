-- ft = filetype, ts = treesitter parsers, lsp = lspconfig server names, fmt = conform formatters
local langs = {
  c      = { ts = { "c" },        lsp = { "clangd" },                  fmt = { "clang-format" } },
  cs     = { ts = { "c_sharp" },  lsp = {},                            fmt = {} }, -- add omnisharp/csharpier later
  rust   = { ts = { "rust" },     lsp = { "rust_analyzer" },           fmt = { "rustfmt" } },
  lua    = { ts = { "lua" },      lsp = { "lua_ls" },                  fmt = { "stylua" } },
  python = { ts = { "python" },   lsp = { "basedpyright", "ruff" },    fmt = { "ruff_format" } },
  sh     = { ts = { "bash" },     lsp = { "bashls" },                  fmt = {} },
  arduino = { ts = { "arduino" }, lsp = {},                            fmt = {} }, -- server is set up by hand below
}

local M = { parsers = { "vim", "vimdoc" }, servers = {}, formatters = {} }

for ft, l in pairs(langs) do
  vim.list_extend(M.parsers, l.ts)
  vim.list_extend(M.servers, l.lsp)
  if #l.fmt > 0 then
    M.formatters[ft] = l.fmt
  end
end

return M
