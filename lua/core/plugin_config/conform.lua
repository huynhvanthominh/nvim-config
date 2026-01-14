require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettier", "eslint_d" },
    typescript = { "prettier", "eslint_d" },
    lua = { "stylua" },
  },

  stop_after_first = true,
})
