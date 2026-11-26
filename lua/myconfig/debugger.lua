local dap = require("dap")
local dapui = require("dapui")
local widgets = require("dap.ui.widgets")

require("nvim-dap-virtual-text").setup()
dapui.setup()
require("dap-python").setup(vim.fn.expand("~/.virtualenvs/debugpy/bin/python"))

dap.listeners.before.attach.dapui_config = dapui.open
dap.listeners.before.launch.dapui_config = dapui.open
dap.listeners.before.event_terminated.dapui_config = dapui.close
dap.listeners.before.event_exited.dapui_config = dapui.close

dap.adapters.lldb = {
  type = "executable",
  command = "/usr/bin/lldb",
  name = "lldb",
}

dap.configurations.cpp = {
  {
    name = "Launch",
    type = "lldb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
    args = {},
  },
}
dap.configurations.c = dap.configurations.cpp

dap.adapters.coreclr = {
  type = "executable",
  command = "netcoredbg",
  args = { "--interpreter=vscode" },
}

dap.configurations.cs = {
  {
    name = "Launch",
    type = "coreclr",
    request = "launch",
    program = function()
      return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
    end,
  },
}

vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint)
vim.keymap.set("n", "<leader>dc", dap.continue)
vim.keymap.set("n", "<leader>df", dap.step_over)
vim.keymap.set("n", "<leader>ds", dap.step_back)
vim.keymap.set("n", "<leader>di", dap.step_into)
vim.keymap.set("n", "<leader>du", dap.step_out)
vim.keymap.set({ "n", "v" }, "<leader>dg", widgets.hover)
vim.keymap.set({ "n", "v" }, "<leader>dp", widgets.preview)
vim.keymap.set("n", "<leader>do", function()
  widgets.centered_float(widgets.frames)
end)
