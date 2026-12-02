local function set_transparent_background()
  local groups = {
    "Normal",
    "NormalNC",
    "NormalFloat",
    "FloatBorder",
    "SignColumn",
    "EndOfBuffer",
    "StatusLine",
    "StatusLineNC",
    "LineNr",
    "CursorLineNr",
    "Pmenu",
    "PmenuSel",
    "TabLine",
    "TabLineFill",
    "TabLineSel",
  }

  for _, group in ipairs(groups) do
    vim.api.nvim_set_hl(0, group, {
      bg = "NONE",
      ctermbg = "NONE",
    })
  end
end

-- Apply transparency
set_transparent_background()

-- Reapply whenever a colorscheme changes
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = set_transparent_background,
})
