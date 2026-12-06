---@type { provider: string, command: string }[]
local configured_provider_binaries = {
  { provider = 'autolith_acp', command = 'autolith' },
  { provider = 'opencode', command = 'opencode' },
}

---@return string
local function get_first_available_provider()
  for _, v in pairs(configured_provider_binaries) do
    if vim.fn.exepath(v.command) ~= nil then
      return v.provider
    end
  end

  return configured_provider_binaries[1].provider
end

---@module 'lz.n'
---@type lz.n.PluginSpec
return {
  'agentic-nvim',

  after = function()
    require('agentic').setup({
      provider = get_first_available_provider(),

      acp_providers = {
        autolith_acp = {
          name = 'Autolith ACP',
          command = 'autolith',
          args = { 'acp' },
        },
      },
    })

    local wk = require('which-key')
    wk.add({
      { '<leader>o', group = 'AI' },
      {
        '<leader>oo',
        function()
          require('agentic').toggle({ auto_add_to_context = true, focus_prompt = true })
        end,
        mode = { 'n', 'v' },
        desc = 'Toggle chat',
      },
      {
        '<leader>oi',
        function()
          require('agentic').add_selection_or_file_to_context()
        end,
        mode = { 'n', 'v' },
        desc = 'Add file or selection',
      },
      {
        '<leader>oO',
        function()
          require('agentic').new_session({ auto_add_to_context = true, focus_prompt = true })
        end,
        mode = { 'n', 'v' },
        desc = 'New chat',
      },
      {
        '<leader>r',
        function()
          require('agentic').restore_session()
        end,
        desc = 'Restore session',
        silent = true,
        mode = { 'n', 'v' },
      },
      {
        '<leader>od',
        function()
          require('agentic').add_current_line_diagnostics()
        end,
        desc = 'Add current line diagnostic',
        mode = { 'n' },
      },
      {
        '<leader>oD',
        function()
          require('agentic').add_buffer_diagnostics()
        end,
        desc = 'Add current buffer diagnostics',
        mode = { 'n' },
      },
    })
  end,
}
