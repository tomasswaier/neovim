local capabilities = require("cmp_nvim_lsp").default_capabilities()

capabilities.textDocument.inlayHint = {
  dynamicRegistration = false,
  resolveSupport = {
    properties = {}
  }
}

local cmp = require("cmp")

cmp.setup({
  snippet = {
    expand = function(args)
      vim.fn["vsnip#anonymous"](args.body)
    end,
  },
  mapping = {
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),

    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  },
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "vsnip" },
  }, {
    { name = "buffer" },
  }),
})

cmp.setup.filetype("gitcommit", {
  sources = cmp.config.sources({
    { name = "git" },
  }, {
    { name = "buffer" },
  }),
})

cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = "buffer" }
  }
})

cmp.setup.cmdline(":", {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = "path" }
  }, {
    { name = "cmdline" }
  }),
  matching = { disallow_symbol_nonprefix_matching = false }
})

vim.lsp.config("clangd", {
  capabilities = capabilities,
})
vim.lsp.enable("clangd")

vim.lsp.config("ts_ls", {
  capabilities = capabilities,
})
vim.lsp.enable("ts_ls")

capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("cssls", {
  capabilities = capabilities,
})
vim.lsp.enable("cssls")

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("html", {
  capabilities = capabilities,
  cmd = { "vscode-html-language-server", "--stdio" },
  filetypes = { "html", "templ", "gohtml", "vue" },
  init_options = {
    configurationSection = { "html", "css", "javascript", "vue" },
    embeddedLanguages = {
      css = true,
      javascript = true,
    },
    provideFormatter = false,
  },
})
vim.lsp.enable("html")

vim.lsp.config("tailwindcss", {
  capabilities = capabilities,
})
vim.lsp.enable("tailwindcss")

vim.lsp.config("gopls", {
  capabilities = capabilities,
})
vim.lsp.enable("gopls")

vim.lsp.config("golangci_lint_ls", {
  capabilities = capabilities,
})
vim.lsp.enable("golangci_lint_ls")

local util = require("lspconfig.util")

vim.lsp.config("omnisharp", {
  capabilities = capabilities,
  root_dir = util.root_pattern("*.sln", "*.csproj", ".git"),
  cmd = {
    "omnisharp",
    "--languageserver",
    "--hostPID", tostring(vim.fn.getpid())
  },
  settings = {
    omnisharp = {
      enableRoslynAnalyzers = true,
      organizeImportsOnFormat = true,
      enableImportCompletion = true,
    }
  }
})
vim.lsp.enable("omnisharp")

vim.lsp.config("asm_lsp", {
  cmd = { "asm-lsp" },
  filetypes = { "asm", "s", "S", "nasm" },
  root_dir = function()
    return vim.fn.getcwd()
  end,
  settings = {
    ["asm-lsp"] = {
      enableHighlighting = true,
      hoverInfo = true,
      completion = true,
    }
  }
})
vim.lsp.enable("asm_lsp")

vim.lsp.config("pylsp", {
  settings = {
    pylsp = {
      plugins = {
        pycodestyle = {
          ignore = { "W391" },
          maxLineLength = 100,
        }
      }
    }
  }
})
vim.lsp.enable("pylsp")
