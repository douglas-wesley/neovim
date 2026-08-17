return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      debounce = 300,
      inlay_hints = { enabled = false },
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "basic",
                diagnosticMode = "openFilesOnly",
                useLibraryCodeForTypes = true,
                autoSearchPaths = false,
                -- exclude = {
                --   "**/node_modules",
                --   "**/venv",
                --   "**/.venv",
                --   "**/.direnv",
                --   "**/__pycache__",
                --   "**/build",
                --   "**/dist",
                --   "**/.pytest_cache",
                --   "**/.mypy_cache",
                --   "**/.ruff_cache",
                -- },
              },
            },
          },
        },
      },
    },
  },
}
