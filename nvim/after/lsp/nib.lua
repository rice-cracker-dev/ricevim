---@type vim.lsp.Config
return {
  cmd = { require('utils').get_builtin_bin('nib'), 'lsp' },
  filetypes = { 'nix' },
  root_markers = { 'nib.toml', 'flake.nix', '.git' },
}
