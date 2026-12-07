-- The Telescope pickers mapped in plugins/telescope.lua, as controlk sources, so the locator
-- reaches them by prefix. Pickers controlk already has are left out: help_tags (?),
-- find_files (p), buffers (b), lsp_document_symbols (.) and multigrep (g, util/multigrep.lua).
-- Each is a controlk builtin (:h controlk-builtin), configured like a Telescope picker.

local builtin = require("controlk.builtin")

return {
  -- <leader>fc: find_files in the Neovim config.
  nvim_config = builtin.find_files({
    prefix = "nc",
    title = "Neovim config files",
    tag = "config",
    cwd = vim.fn.stdpath("config"),
  }),
  -- <leader>fn: find_files in lazy.nvim's plugin directory.
  nvim_plugins = builtin.find_files({
    prefix = "np",
    title = "Neovim plugin files (lazy)",
    tag = "plugin",
    cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy"),
  }),
  -- <leader>cl: colorscheme, as Telescope's with enable_preview. Enter saves the choice for the
  -- next session at once (util/persist_colorscheme.lua also saves at exit).
  colorschemes = builtin.colorscheme({
    prefix = "th",
    title = "Colorschemes (themes)",
    enable_preview = true,
    on_select = function(name)
      require("util.persist_colorscheme").save(name)
    end,
  }),
  -- <leader>fd: lsp_definitions, like Vim's gd.
  lsp_definitions = builtin.lsp_definitions({ prefix = "gd" }),
  -- <leader>fm: lsp_implementations, like Neovim's gri.
  lsp_implementations = builtin.lsp_implementations({ prefix = "gi" }),
}
