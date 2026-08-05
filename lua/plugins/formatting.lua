return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        kotlin = { "ktlint" },
      },
      formatters = {
        ktlint = {
          -- Questo forza ktlint a comportarsi da formatter attivo
          args = { "--format", "--stdin-display-name", "$FILENAME", "-" },
        },
      },
    },
  },
}
