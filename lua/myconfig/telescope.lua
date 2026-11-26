local builtin = require("telescope.builtin")

require("telescope").setup({
  defaults = {
    file_ignore_patterns = { "%.class" },
  },
  pickers = {
    find_files = { theme = "ivy" },
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "TelescopeResults",
  command = "setlocal nofoldenable",
})

vim.keymap.set("n", "<leader>ff", builtin.find_files)
vim.keymap.set("n", "<leader>fg", builtin.live_grep)
vim.keymap.set("n", "<leader>fb", builtin.buffers)
vim.keymap.set("n", "<leader>fh", builtin.help_tags)
