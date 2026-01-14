require("lazy").setup({

  -- 🎨 Theme
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  "ellisonleao/gruvbox.nvim",
  "dracula/vim",

  -- 🧩 Core
  "tpope/vim-commentary",
  "tpope/vim-surround",
  "tpope/vim-fugitive",
  "christoomey/vim-tmux-navigator",
  "preservim/vimux",
  "vim-test/vim-test",
  "mattn/emmet-vim",

  -- 🌳 File / UI
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },
  "nvim-lualine/lualine.nvim",
  "stevearc/oil.nvim",

  -- 🌲 Treesitter (FIX LỖI CỦA BẠN)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
      event = { "BufReadPost", "BufNewFile" }, -- đảm bảo load
    config = function()
      -- require("nvim-treesitter.configs").setup({
      --   ensure_installed = {
      --     "lua",
      --     "javascript",
      --     "typescript",
      --     "json",
      --     "html",
      --     "css",
      --   },
      --   highlight = { enable = true },
      --   indent = { enable = true },
      -- })
    end,
  },

  -- ✨ Git
  "lewis6991/gitsigns.nvim",

  -- 🤖 Completion
  "hrsh7th/nvim-cmp",
  "hrsh7th/cmp-nvim-lsp",
  "L3MON4D3/LuaSnip",
  "saadparwaiz1/cmp_luasnip",
  "rafamadriz/friendly-snippets",

  -- 🤖 Copilot (CHỈ CẦN 1 CÁI)
  "github/copilot.vim",

  -- 🛠 LSP
  "williamboman/mason.nvim",
  "williamboman/mason-lspconfig.nvim",
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
  },
  -- 🔍 Telescope
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.4",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "isak102/telescope-git-file-history.nvim",
      "tpope/vim-fugitive",
    },
  },

  -- 🧹 Formatter
  {
    "stevearc/conform.nvim",
    opts = {},
  },

  -- 📄 Preview
  {
    "vinnymeller/swagger-preview.nvim",
    build = "npm install -g swagger-ui-watcher",
  },
  {
    "iamcco/markdown-preview.nvim",
    build = "cd app && npm install",
  },
})
