---@module 'conform'
---@type conform.FormatterConfig
return {
  command = require('conform.util').from_node_modules('oxfmt'),
  require_cwd = true,
  cwd = require('conform.util').root_file({
    '.oxfmtrc.json',
    '.oxfmtrc.jsonc',
    'oxfmt.config.ts',
    'oxfmt.config.mts',
  }),
}
