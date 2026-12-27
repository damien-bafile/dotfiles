return {
  -- Odin language server (ols), installed automatically via Mason
  {
    "neovim/nvim-lspconfig",
    opts = {
      ---@type lspconfig.options
      servers = {
        ols = {},
      },
    },
  },

  -- make sure Mason installs ols even if nothing attaches yet
  {
    "mason-org/mason.nvim",
    opts_extend = { "ensure_installed" },
    opts = {
      ensure_installed = { "ols" },
    },
  },

  -- register the .odin filetype (not built into Neovim)
  {
    "LazyVim/LazyVim",
    init = function()
      vim.filetype.add({ extension = { odin = "odin" } })
    end,
  },

  -- Odin treesitter parser
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "odin" })
      end
    end,
  },
}
