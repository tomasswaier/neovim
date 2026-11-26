require("myconfig.plugins")
require("myconfig.opt")
require("myconfig.completion")
require("myconfig.lsp")
require("myconfig.telescope")
require("myconfig.debugger")
require("myconfig.remap")

local colorschemes = {
  go = "habamax",
  javascript = "vimterial_dark",
  html = "retrobox",
  c = "catppuccin",
  cs = "vscode",
  typ = "kanagawa",
  lua = "kanagawa-dragon",
  vue = "catppuccin",
  tsx= "retrobox",
}

vim.api.nvim_create_autocmd("FileType", {
  pattern = vim.tbl_keys(colorschemes),
  callback = function(event)
    vim.cmd.colorscheme(colorschemes[event.match])
  end,
})
