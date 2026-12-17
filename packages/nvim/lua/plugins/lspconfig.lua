return {
  "nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  after = function()
    vim.diagnostic.config({
      virtual_text = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = " ",
          [vim.diagnostic.severity.WARN] = " ",
          [vim.diagnostic.severity.INFO] = " ",
          [vim.diagnostic.severity.HINT] = " ",
        },
        texthl = {
          [vim.diagnostic.severity.ERROR] = "Error",
          [vim.diagnostic.severity.WARN] = "Warn",
          [vim.diagnostic.severity.HINT] = "Hint",
          [vim.diagnostic.severity.INFO] = "Info",
        },
        numhl = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN] = "",
          [vim.diagnostic.severity.HINT] = "",
          [vim.diagnostic.severity.INFO] = "",
        },
      },
      underline = true,
      float = {
        border = "rounded",
        format = function(diagnostic)
          return string.format(
            "%s (%s) [%s]",
            diagnostic.message,
            diagnostic.source,
            diagnostic.code or diagnostic.user_data.lsp.code
          )
        end,
      },
    })

    vim.api.nvim_create_autocmd("LspProgress", {
      callback = function(ev)
        local value = ev.data.params.value
        vim.api.nvim_echo({ { value.message or "done" } }, false, {
          id = "lsp." .. ev.data.params.token,
          kind = "progress",
          source = "vim.lsp",
          title = value.title,
          status = value.kind ~= "end" and "running" or "success",
          percent = value.percentage,
        })
      end,
    })

    vim.lsp.enable("basedpyright")
    vim.lsp.enable("ruff")
    vim.lsp.enable("bashls")
    vim.lsp.enable("clangd")
    vim.lsp.enable("lua_ls")
    vim.lsp.enable("nixd")
    vim.lsp.enable("texlab")
    vim.lsp.enable("marksman")
    vim.lsp.enable("nushell")
    vim.lsp.enable("astro")
    vim.lsp.enable("ts_ls")
    vim.lsp.enable("hls")
  end,
  keys = {
    {
      "<C-n>",
      "<cmd>lua vim.diagnostic.jump({count=1, float=true})<cr>",
      desc = "lsp next",
    },
    {
      "<C-p>",
      "<cmd>lua vim.diagnostic.jump({count=-1, float=true})<cr>",
      desc = "lsp prev",
    },
    {
      "<leader>ch",
      "<cmd>lua vim.diagnostic.open_float()<CR>",
      desc = "[C]ode [H]over Diagnostic",
    },
  },
}
