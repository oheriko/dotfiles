return {
  cmd = { "yaml-language-server", "--stdio" },
  filetypes = { "yaml", "yaml.ansible" },
  root_markers = { ".yamllint", ".git" },
}
