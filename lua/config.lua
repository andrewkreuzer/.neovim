local M = {}

M.setup = function()
  require('options')
  require('autocmds')
  require('keymaps')
  require('ft')
  require('_lazy')
  require('theme')
  require('terminal')
end

return M
