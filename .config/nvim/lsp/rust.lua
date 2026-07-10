return {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", "rust-project.json", ".git" },
  settings = {
    ["rust-analyzer"] = {
      completion = {
        callable = {
          snippets = "fill_arguments",
        },
        privateEditable = {
          enable = true,
        },
      },
      imports = {
        granularity = {
          group = "crate",
        },
        merge = {
          glob = false,
        },
      },
    },
  },
}
