vim.keymap.set("i", "jk", "<Esc>", { silent = true })
vim.keymap.set("t", "jk", "<C-\\><C-n>")
vim.keymap.set("n", "<leader>nn", vim.cmd.tabnew)
vim.keymap.set("n", "<space>e", vim.diagnostic.open_float)
vim.keymap.set("n", "<space>q", vim.diagnostic.setloclist)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"
    vim.bo[ev.buf].expandtab = true

    local function map(mode, lhs, rhs)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf })
    end

    map("n", "gD", vim.lsp.buf.declaration)
    map("n", "gd", vim.lsp.buf.definition)
    map("n", "K", vim.lsp.buf.hover)
    map("n", "gi", vim.lsp.buf.implementation)
    map("n", "gr", vim.lsp.buf.references)
    map("n", "<C-k>", vim.lsp.buf.signature_help)
    map("n", "<space>wa", vim.lsp.buf.add_workspace_folder)
    map("n", "<space>wr", vim.lsp.buf.remove_workspace_folder)
    map("n", "<space>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end)
    map("n", "<space>D", vim.lsp.buf.type_definition)
    map("n", "<space>rn", vim.lsp.buf.rename)
    map({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action)
    map("n", "<space>f", function()
      vim.lsp.buf.format({ async = true })
    end)

    -- OmniSharp: navigate into decompiled/metadata sources
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client.name == "omnisharp" then
      local omnisharp = require("omnisharp_extended")
      map("n", "gd", omnisharp.lsp_definition)
      map("n", "gr", omnisharp.lsp_references)
      map("n", "gi", omnisharp.lsp_implementation)
      map("n", "<space>D", omnisharp.lsp_type_definition)
    end
  end,
})
