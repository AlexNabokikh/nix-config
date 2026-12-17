return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      bashls = {},
      gopls = {
        settings = {
          gopls = {
            analyses = {
              nilness = false,
              printf = false,
              unusedparams = false,
            },
          },
        },
      },
      jsonls = {},
      nixd = {
        cmd = { "nixd", "--log=error" },
      },
      pyright = {
        settings = {
          pyright = {
            disableOrganizeImports = true,
          },
          python = {
            analysis = {
              typeCheckingMode = "basic",
            },
          },
        },
      },
      ruff = {
        on_attach = function(client)
          -- Let Pyright handle Python hover requests.
          client.server_capabilities.hoverProvider = false
        end,
      },
      tofu_ls = {},
      yamlls = {},
    },
  },
}
