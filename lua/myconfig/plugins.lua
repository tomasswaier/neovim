require("pckr").add({
  -- Completion and snippets
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-nvim-lsp",
  "hrsh7th/cmp-buffer",
  "hrsh7th/cmp-path",
  "hrsh7th/cmp-cmdline",
  "hrsh7th/cmp-vsnip",
  "hrsh7th/vim-vsnip",
  "rafamadriz/friendly-snippets",

  -- LSP and language tooling
  "neovim/nvim-lspconfig",
  "fatih/vim-go",
  "integralist/vim-mypy",
  "sbdchd/neoformat",
  "Hoffs/omnisharp-extended-lsp.nvim",

  -- Debugging
  "mfussenegger/nvim-dap",
  "mfussenegger/nvim-dap-python",
  "theHamsta/nvim-dap-virtual-text",
  { "rcarriga/nvim-dap-ui", requires = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" } },

  -- Navigation
  { "nvim-telescope/telescope.nvim", requires = { "nvim-lua/plenary.nvim" } },

  -- Colorschemes
  "catppuccin/nvim",
  "rebelot/kanagawa.nvim",
  "nyoom-engineering/oxocarbon.nvim",
  "larsbs/vimterial_dark",
  "Mofiqul/vscode.nvim",
  { "chrsm/paramount-ng.nvim", requires = { "rktjmp/lush.nvim" } },
})
