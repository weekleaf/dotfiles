return {
  {
    'NeogitOrg/neogit',
    lazy = true,
    dependencies = {
      'sindrets/diffview.nvim',
      'nvim-telescope/telescope.nvim',
    },
    cmd = 'Neogit',
    opts = {
      kind = 'replace',
      commit_editor = { kind = 'replace' },
    },
    keys = {
      { '<leader>ng', '<cmd>Neogit<cr>', desc = 'Show Neogit UI' },
    },
  },
}
