vim.pack.add({ 'https://github.com/gbprod/nord.nvim' })

-- The light theme is Foxberry, which install.sh clones. It isn't a colorscheme
-- of its own but hooks that recolor nord.nvim when 'background' is light.
-- Its on_colors replaces nord.nvim's internal nord.utils.darken, which isn't
-- part of nord.nvim's documented API, so a nord.nvim update can break it.
vim.opt.runtimepath:append(vim.fn.expand('~/.local/share/foxberry/themes/neovim'))
local has_foxberry, foxberry = pcall(require, 'foxberry')
require('nord').setup({
  on_colors = function()
    if has_foxberry then foxberry.on_colors() end
  end,
  on_highlights = function(highlights)
    if has_foxberry then foxberry.on_highlights(highlights) end
  end,
})

--- Colorscheme and status line colors for each theme of ~/.config/bin/theme.
local themes = {
  dark = {
    colorscheme = 'nord',
    statusline = { bg = '#2E3440', bright = '#D8DEE9', default = '#585b70' },
  },
  light = {
    colorscheme = 'nord',
    -- Foxberry's background and its mappings of the dark colors.
    statusline = { bg = '#ECEFF4', bright = '#3B4252', default = '#6A7488' },
  },
}

-- Written by ~/.config/bin/theme.
local state_dir = vim.fn.expand('~/.local/state/dotfiles')
local state_file = state_dir .. '/theme'

--- Reads the theme picked by ~/.config/bin/theme.
--- @return 'dark'|'light'
local function read_theme()
  local ok, lines = pcall(vim.fn.readfile, state_file, '', 1)
  return ok and lines[1] == 'light' and 'light' or 'dark'
end

-- Loading a colorscheme clears these, so set them again after each one.
vim.api.nvim_create_autocmd('ColorScheme', {
  callback = function()
    local colors = themes[vim.o.background].statusline
    vim.api.nvim_set_hl(0, 'StatusLineBright', { fg = colors.bright, bg = colors.bg })
    vim.api.nvim_set_hl(0, 'StatusLineDefault', { fg = colors.default, bg = colors.bg })
  end,
})

--- @param name 'dark'|'light'
local function apply(name)
  -- Before the colorscheme, as nord leaves 'background' alone.
  vim.o.background = name
  vim.cmd.colorscheme(themes[name].colorscheme)
end

local current = read_theme()
apply(current)

-- The directory is watched rather than the file, which the script replaces.
vim.fn.mkdir(state_dir, 'p')
local watcher = assert(vim.uv.new_fs_event())
watcher:start(state_dir, {}, vim.schedule_wrap(function(_, filename)
  if filename ~= 'theme' then return end
  local theme = read_theme()
  if theme == current then return end
  current = theme
  apply(theme)
end))
