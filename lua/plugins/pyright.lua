return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "off", -- Be less strict
                diagnosticMode = "openFilesOnly",
                reportMissingTypeStubs = false, -- Don't warn about missing stubs
                reportMissingModuleSource = false, -- Don't warn about missing sources
              },
            },
          },
        },
      },
    },
  },
}
