vim.loader.enable()

-- Tell the linter that vim is a valid global
_G.vim = vim

local opt = vim.opt

opt.relativenumber = true
opt.number = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.expandtab = true
opt.ignorecase = true
opt.smartcase = true
opt.termguicolors = true
opt.clipboard:append("unnamedplus")
opt.cursorline = true
opt.autoread = true
opt.conceallevel = 2

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.opt.fillchars:append({ vert = ' ' })

-- Add LuaRocks paths for image.nvim
package.path = package.path .. ";" .. vim.fn.expand("$HOME") .. "/.luarocks/share/lua/5.1/?/init.lua"
package.path = package.path .. ";" .. vim.fn.expand("$HOME") .. "/.luarocks/share/lua/5.1/?.lua"

-- Silence the "client.is_stopped is deprecated" warning emitted by outdated
-- plugins (nvim-lspconfig, nvim-colorizer) that still call the function-style
-- client.is_stopped() instead of the client:is_stopped() method.
-- Every other deprecation warning is left intact (important on this nvim -dev build).
local orig_deprecate = vim.deprecate
vim.deprecate = function(name, ...)
  if name == "client.is_stopped" then
    return
  end
  return orig_deprecate(name, ...)
end

-- Install/load plugins via vim.pack
require("pack")

-- Load plugin configs (keymaps, setup functions)
require("plugins")

-- Configure diagnostics
vim.g.skip_ts_context_commentstring_module = true
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Make .eml files use the mail filetype
vim.filetype.add({ extension = { eml = 'mail' } })

-- This comes last
-- No background fill: inherit the terminal's background (see also
-- g:dracula_colorterm=0 in plugins/dracula.lua)
vim.cmd[[highlight Normal guibg=NONE ctermbg=NONE]]
vim.cmd[[highlight CursorLineNr guifg=#FF80BF ctermfg=212]]
vim.cmd[[highlight CursorLine guibg=NONE ctermbg=NONE]]

-- Keymaps moved to lua/plugins/fzf-lua.lua
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { silent = true, desc = 'Clear search highlighting' })

