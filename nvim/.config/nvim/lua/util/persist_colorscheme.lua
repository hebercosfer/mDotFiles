-- Keep the colorscheme across sessions, per working directory: the one active when Neovim exits
-- is the one the next session started in the same directory begins with, however it was chosen
-- (<leader>cl, controlk's `th`, `:colorscheme`). A directory with none saved yet starts with the
-- last colorscheme saved anywhere. A preview that Esc undid is never saved: only the theme active
-- at exit counts.

local M = {}

local STATE = vim.fn.stdpath("state")
-- The last colorscheme saved in any directory: the fallback for a directory with none of its own.
local LAST = vim.fs.joinpath(STATE, "colorscheme")
local DIR = vim.fs.joinpath(STATE, "colorschemes")

--- The file of the global working directory, its path with `%` for each separator, as 'undodir'.
---@return string
local function cwd_file()
  local cwd = vim.fs.normalize(vim.fn.getcwd(-1, -1))
  return vim.fs.joinpath(DIR, (cwd:gsub("[/\\:]", "%%")))
end

--- Apply the saved colorscheme and 'background', or `default` when none is saved or it fails.
---@param default string
function M.load(default)
  local file = cwd_file()
  if vim.fn.filereadable(file) == 0 then
    file = LAST
  end
  local saved = vim.fn.filereadable(file) == 1 and vim.fn.readfile(file) or {}
  local name, background = saved[1], saved[2]
  if background == "dark" or background == "light" then
    vim.o.background = background
  end
  if not (name and name ~= "" and pcall(vim.cmd.colorscheme, name)) then
    vim.cmd.colorscheme(default)
  end
end

--- Save `name` and the current 'background' now, as the colorscheme of the next session in this
--- working directory, and of the next one in a directory with none saved.
---@param name string
function M.save(name)
  local lines = { name, vim.o.background }
  vim.fn.mkdir(DIR, "p")
  pcall(vim.fn.writefile, lines, cwd_file())
  pcall(vim.fn.writefile, lines, LAST)
end

--- Save the active colorscheme when Neovim exits.
function M.setup()
  vim.api.nvim_create_autocmd("VimLeavePre", {
    group = vim.api.nvim_create_augroup("persist_colorscheme", { clear = true }),
    callback = function()
      if vim.g.colors_name then
        M.save(vim.g.colors_name)
      end
    end,
  })
end

return M
