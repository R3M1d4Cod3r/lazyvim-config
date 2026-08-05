return {
  -- Importa l'extra standard di LazyVim
  { import = "lazyvim.plugins.extras.lang.kotlin" },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Disabilita completamente kotlin_lsp (JetBrains) che crea l'errore nei log
        kotlin_lsp = {
          autostart = false,
          enabled = false,
          cmd = { "true" }, -- placeholder per evitare l'errore "not executable"
        },
        -- Configurazione corretta per kotlin-language-server
        kotlin_language_server = {
          enabled = true,
          mason = true,
        },
      },
    },
  },
}
