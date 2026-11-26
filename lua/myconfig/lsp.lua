vim.lsp.config("*", {
  capabilities = require("cmp_nvim_lsp").default_capabilities(),
})

vim.lsp.config("html", {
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

vim.lsp.config("omnisharp", {
  settings = {
    FormattingOptions = {
      EnableEditorConfigSupport = true,
      OrganizeImports = true,
    },
    RoslynExtensionsOptions = {
      EnableAnalyzersSupport = true,
      EnableImportCompletion = true,
      EnableDecompilationSupport = true,
    },
  },
})

vim.lsp.config("asm_lsp", {
  filetypes = { "asm", "s", "S", "nasm" },
  root_dir = function(_, on_dir)
    on_dir(vim.fn.getcwd())
  end,
  settings = {
    ["asm-lsp"] = {
      enableHighlighting = true,
      hoverInfo = true,
      completion = true,
    },
  },
})

vim.lsp.config("pylsp", {
  settings = {
    pylsp = {
      plugins = {
        pycodestyle = {
          ignore = { "W391" },
          maxLineLength = 100,
        },
      },
    },
  },
})

vim.lsp.enable({
  "clangd",
  "ts_ls",
  "eslint",
  "jsonls",
  "cssls",
  "html",
	--"tailwindcss",
  "gopls",
  "golangci_lint_ls",
  "omnisharp",
  "asm_lsp",
  "pylsp",
})
