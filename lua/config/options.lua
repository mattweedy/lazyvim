-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- LSP Server to use for Python.
-- Set to "basedpyright" to use basedpyright instead of pyright.
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
-- Set to "ruff_lsp" to use the old LSP implementation version.
-- vim.g.lazyvim_python_ruff = "ruff"

-- Set UTF-8 encoding (encoding and termencoding are removed in Neovim 0.9+)
vim.opt.fileencoding = "utf-8"
vim.o.fileencodings = "ucs-bom,utf-8,default,latin1"

-- Also ensure file recognition
vim.opt.fileformats = "unix,dos,mac"

-- Minimum lines above/below cursor
vim.opt.scrolloff = 12
vim.opt.sidescrolloff = 12
