local M = {}

local setup_theme = function(config)
  -- `hi clear` is expensive (it reloads all builtin groups). Skip it when no
  -- colorscheme is loaded yet: highlights are already at their defaults then.
  if vim.g.colors_name then
    vim.cmd("hi clear") -- also unsets g:colors_name
  end

  require("posterpole.highlighs").set_all("posterpole", config)

  vim.g.colors_name = "posterpole"
end

vim.api.nvim_create_user_command("PosterpoleToggleBG", function()
  local config = require("posterpole.config").current
  config.transparent = not config.transparent
  setup_theme(config)
end, {})

M._colorscheme = function()
  local config = require("posterpole.config").current
  setup_theme(config)
end

M.setup = require("posterpole.config").setup

return M
