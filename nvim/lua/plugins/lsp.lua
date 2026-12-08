return {
  -- Mason installs servers, mason-lspconfig auto-enables them
  { "williamboman/mason.nvim", opts = {} },
  { "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig",
      "saghen/blink.cmp" },
    config = function()
      local caps = require("blink.cmp").get_lsp_capabilities()
      vim.lsp.config("*", { capabilities = caps })
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } } } },
      })
      -- Vue: vtsls (replaces ts_ls) hosts the Vue TS plugin; vue_ls handles templates/styles
      vim.lsp.config("vtsls", {
        filetypes = { "javascript", "javascriptreact", "typescript",
          "typescriptreact", "vue" },
        settings = { vtsls = { tsserver = { globalPlugins = { {
          name = "@vue/typescript-plugin",
          location = vim.fn.expand(
            "$MASON/packages/vue-language-server/node_modules/@vue/language-server"),
          languages = { "vue" },
          configNamespace = "typescript",
        } } } } },
      })
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "vtsls", "vue_ls", "eslint", "gopls",
          "kotlin_language_server", "jsonls", "graphql" },
        automatic_enable = { exclude = { "ts_ls" } }, -- would duplicate vtsls
      })
    end },

  -- Completion
  { "saghen/blink.cmp", version = "1.*",
    opts = {
      keymap = { preset = "default" }, -- <C-y> accept, <C-n>/<C-p> select
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    } },
}
