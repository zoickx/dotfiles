-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- NEOVIDE
-- Snappier neovide animations
vim.g.neovide_cursor_animate_in_insert_mode = true
vim.g.neovide_scroll_animation_length = 0.07
vim.g.neovide_cursor_animation_length = 0.025
vim.g.neovide_cursor_trail_size = 0.1
vim.o.guifont = "{{mono_font_family}}:h{{mono_font_size}}"

-- NVIM
vim.wo.relativenumber = false
vim.opt.signcolumn = "number"
vim.g.autoformat = false
