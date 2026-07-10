return {
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = { "typescript", "typescriptreact" },
  root_markers = { "tsconfig.json", "package.json", ".git" },
  settings = {
    typescript = {
      suggest = {
        enabled = true,
        autoImports = true,
        paths = true,
      },
      completion = {
        enabled = true,
        completeFunctionCalls = true,
      },
    },
    javascript = {
      suggest = {
        enabled = true,
        autoImports = true,
        paths = true,
      },
      completion = {
        enabled = true,
        completeFunctionCalls = true,
      },
    },
  },
}
