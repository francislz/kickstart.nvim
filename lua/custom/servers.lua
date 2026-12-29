-- LSP servers and Mason tools added on top of kickstart's own list (see SECTION 6 in init.lua).
return {
  ---@type table<string, vim.lsp.Config>
  servers = {
    ts_ls = {},
    eslint = {},
    gopls = {
      settings = {
        gopls = {
          staticcheck = true,
          usePlaceholders = true,
          analyses = { unusedparams = true, nilness = true, unusedwrite = true },
          -- Toggle with <leader>th
          hints = {
            assignVariableTypes = true,
            compositeLiteralFields = true,
            constantValues = true,
            parameterNames = true,
            rangeVariableTypes = true,
          },
        },
      },
    },
  },
  tools = { 'goimports', 'golangci-lint', 'delve' },
}
