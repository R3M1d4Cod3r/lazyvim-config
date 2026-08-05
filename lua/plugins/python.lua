return {}
--[[
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          -- Facoltativo: root_dir basato su file tipici Python
          root_dir = function(fname)
            return require("lspconfig.util").root_pattern(
              "pyproject.toml",
              "setup.py",
              "setup.cfg",
              "requirements.txt",
              ".git"
            )(fname)
          end,
        },
      },
    },
  },
}
]]
