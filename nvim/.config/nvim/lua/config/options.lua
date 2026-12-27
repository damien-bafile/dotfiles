-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Neovide: window chrome follows the editor background (black), so the
-- title bar stays dark even if macOS switches to light mode
if vim.g.neovide then
  vim.g.neovide_theme = "bg_color"
end

-- Tuned Catppuccin Mocha look (matching the custom VS Code / Emacs
-- theme): black editor background, near-black panels, mauve strings &
-- selection, lavender cursor. Registered here (before lazy.nvim runs)
-- so the ColorScheme autocmd catches LazyVim's early `colorscheme
-- catppuccin` call, which happens before the catppuccin plugin loads.
-- Applied at runtime after every catppuccin load so it always wins
-- over whatever the compiled theme cache did.
do
  -- fixed mocha constants (crust matches our color_overrides)
  local mauve, lavender, crust, surface0 = "#cba6f7", "#b4befe", "#030304", "#313244"

  local function apply_look()
    if not vim.g.colors_name or not vim.g.colors_name:find("^catppuccin") then
      return
    end
    local overrides = {
      -- black editor background
      Normal = { bg = "#000000" },
      NormalNC = { bg = "#000000" },
      -- near-black panels
      Pmenu = { bg = "#050507" },
      PmenuSbar = { bg = "#030304" },
      PmenuSel = { bg = lavender, fg = "#11111b", bold = true },
      -- strings render mauve, matching the keyword accent
      ["@string"] = { fg = mauve },
      String = { fg = mauve },
      -- mauve selection bar on the black background
      Visual = { bg = mauve },
      -- lavender cursor
      Cursor = { bg = lavender, fg = crust },
      CursorIM = { bg = lavender, fg = crust },
      -- subtler window chrome so panels stay near-black
      FloatBorder = { fg = surface0 },
      WinSeparator = { fg = surface0 },
    }
    for group, spec in pairs(overrides) do
      vim.api.nvim_set_hl(0, group, spec)
    end
  end

  local group = vim.api.nvim_create_augroup("catppuccin-tuned", { clear = true })
  vim.api.nvim_create_autocmd("ColorScheme", { group = group, pattern = "*", callback = apply_look })
  -- re-apply once startup completes (LazyVim may load the colorscheme
  -- before lazy.nvim finishes, and plugins can touch highlights later)
  vim.api.nvim_create_autocmd("VimEnter", {
    group = group,
    callback = function()
      apply_look()
      -- Emacs look: no current-line highlight (LazyVim enables it in
      -- its own options, which load after this file)
      vim.opt.cursorline = false
    end,
  })
end
