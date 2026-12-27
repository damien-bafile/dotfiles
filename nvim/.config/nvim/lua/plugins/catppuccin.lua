return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      -- panel colors; the full tuned look (black bg, mauve strings,
      -- selection, cursor) is enforced in lua/config/options.lua
      color_overrides = {
        mocha = {
          base = "#000000",
          mantle = "#050507",
          crust = "#030304",
        },
      },
      integrations = {
        blink_cmp = true,
        fidget = true,
        gitsigns = true,
        mini = true,
        native_lsp = { enabled = true },
        neotree = true,
        noice = true,
        notify = true,
        treesitter = true,
        which_key = true,
      },
    },
  },
  -- Configure LazyVim to load catppuccin
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
