return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        kotlin_language_server = {
          root_dir = function(fname)
            return require("lspconfig.util").root_pattern("settings.gradle.kts", "build.gradle.kts", "build.gradle")(
              fname
            )
          end,
        },
      },
    },
  },
}
