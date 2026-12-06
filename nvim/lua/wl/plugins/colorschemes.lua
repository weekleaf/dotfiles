return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    opts = {},
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    opts = {},
  },
  {
    "oskarnurm/koda.nvim",
    lazy = false,
    priority = 1000,
  },
  {
    'ThunderBoltCODMYT/gruber-darker.vim',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd('colorscheme gruber-darker')
    end,
  },
}
