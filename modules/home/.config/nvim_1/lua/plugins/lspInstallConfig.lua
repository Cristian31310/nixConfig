return {
  {
    -- nvim emmet para abreviaturas con tab

    "neovim/nvim-lspconfig",
    -- lazy = true,
    opts = {
      servers = {
        emmet_language_server = {
          filetypes = {
            "html",
            "php",
            "vue",
            "javascript",
            "css",
            "scss",
            "javascriptreact",
            "typescriptreact",
            "typescript",
          },
        },
        html_lsp = {},
        lua_language_server = {},
        -- nil_lsp = {},
      },
    },
  },

  -- "csskit",
  -- "alejandra",
  -- "html-lsp",
  --
  -- "css-lsp",
  -- "css-variables-languaje-server",
  -- "emmet_language_server",
  {
    "mason-org/mason.nvim",
    -- lazy = true,
    opts = {
      ensure_installed = {
        "stylua",
        "shellcheck",
        "shfmt",
        "flake8",
        "php-debug-adapter",
        "phpstan",
        "pretty-php",
        "html-lsp",
        "statix",
        "alejandra",
      },
    },
  },
}
