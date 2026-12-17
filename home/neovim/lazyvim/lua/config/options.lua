-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.winbar = "%=%m %f"
vim.g.snacks_animate = false
vim.g.filetype_tf = "terraform"

vim.filetype.add({
  extension = { tofu = "opentofu" },
})
vim.treesitter.language.register("terraform", "opentofu")
