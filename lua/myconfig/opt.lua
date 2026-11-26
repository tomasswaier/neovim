vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.foldmethod = "indent"

vim.g.neoformat_run_all_formatters = 1

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("fmt", {}),
  command = "Neoformat",
})

vim.api.nvim_create_user_command("W", "write", {})
