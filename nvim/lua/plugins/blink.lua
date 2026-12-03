return {
    "saghen/blink.cmp",
    version = "1.*", -- Downloads pre-built Rust binaries automatically
    opts = {
      keymap = { preset = "default" }, -- <C-y> to accept, <C-n>/<C-p> to navigate
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
}

