return {
  { import = "lazyvim.plugins.extras.lang.kotlin" },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- 1. DISABILITA il server che causa l'errore nel log
        kotlin_language_server = { enabled = false },

        -- 2. CONFIGURA quello di JetBrains correttamente
        kotlin_lsp = {
          enabled = true,
          cmd = { "/home/christian/.local/share/nvim/mason/bin/kotlin-lsp", "--stdio" },
          filetypes = { "kotlin" },
          root_dir = function(fname)
            local util = require("lspconfig.util")
            -- Cerca i file di progetto, se non li trova usa la directory corrente
            return util.root_pattern(
              "settings.gradle",
              "settings.gradle.kts",
              "build.gradle",
              "build.gradle.kts",
              "pom.xml",
              ".git"
            )(fname) or vim.fn.getcwd()
          end,
          single_file_support = true,
        },
      },
    },
  },
}
