return  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp" },
    config = function()
      -- Pass blink.cmp capabilities to clangd
      local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Neovim 0.11+ syntax:
      vim.lsp.config("clangd", { capabilities = capabilities })
      vim.lsp.enable("clangd")

      -- (If using Neovim 0.10, replace the two lines above with):
      -- require("lspconfig").clangd.setup({ capabilities = capabilities })
    end,
}
