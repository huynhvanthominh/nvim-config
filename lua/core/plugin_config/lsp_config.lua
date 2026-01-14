-- =========================
-- Mason
-- =========================
require("mason").setup()

require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",
    "html",
    "tailwindcss",
    "cssls",
    "ts_ls",
    "jsonls",
    "eslint",
  },
})

-- =========================
-- Capabilities (nvim-cmp)
-- =========================
local capabilities = vim.tbl_deep_extend(
  "force",
  vim.lsp.protocol.make_client_capabilities(),
  require("cmp_nvim_lsp").default_capabilities()
)

-- =========================
-- LSP CONFIG (NEW API)
-- =========================

-- Lua
vim.lsp.config("lua_ls", {
  capabilities = capabilities,
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = {
          vim.env.VIMRUNTIME .. "/lua",
          vim.fn.stdpath("config") .. "/lua",
        },
      },
    },
  },
})

-- TypeScript / JavaScript / Vue
vim.lsp.config("ts_ls", {
  capabilities = capabilities,
  init_options = {
    plugins = {
      {
        name = "@vue/typescript-plugin",
        location = "/usr/local/lib/node_modules/@vue/typescript-plugin",
        languages = { "javascript", "typescript", "vue" },
      },
    },
  },
  settings = {
    preferences = {
      includeCompletionsForModuleExports = true,
      includeCompletionsForImportStatements = true,
      importModuleSpecifier = "non-relative",
    },
  },
  filetypes = {
    "javascript",
    "typescript",
    "vue",
    "typescriptreact",
    "javascriptreact",
  },
})

-- HTML
vim.lsp.config("html", {
  capabilities = capabilities,
  settings = {
    html = {
      format = {
        templating = true,
        wrapAttributes = "auto",
      },
      hover = {
        documentation = true,
        references = true,
      },
    },
  },
})

-- CSS
vim.lsp.config("cssls", {
  capabilities = capabilities,
})

-- Tailwind
vim.lsp.config("tailwindcss", {
  capabilities = capabilities,
})

-- JSON
vim.lsp.config("jsonls", {
  capabilities = capabilities,
})

-- ESLint
vim.lsp.config("eslint", {
  capabilities = capabilities,
})

-- Solidity
vim.lsp.config("solidity", {
  capabilities = capabilities,
})

-- Cucumber / Gherkin
vim.lsp.config("cucumber_language_server", {
  capabilities = capabilities,
  cmd = { "cucumber-language-server", "--stdio" },
  filetypes = { "gherkin" },
  root_markers = { "package.json", ".git" },
})

-- =========================
-- ENABLE LSPs
-- =========================
vim.lsp.enable({
  "lua_ls",
  "ts_ls",
  "html",
  "cssls",
  "tailwindcss",
  "jsonls",
  "eslint",
  "solidity",
  "cucumber_language_server",
})

-- =========================
-- LspAttach keymaps (GIỮ NGUYÊN)
-- =========================
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

    local opts = { buffer = ev.buf }
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
    vim.keymap.set("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
    vim.keymap.set("n", "<space>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, opts)
    vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<space>f", function()
      vim.lsp.buf.format({ async = true })
    end, opts)
  end,
})

-- =========================
-- Filetype
-- =========================
vim.filetype.add({
  extension = {
    feature = "gherkin",
  },
})
