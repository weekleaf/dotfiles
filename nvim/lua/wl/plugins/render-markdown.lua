return {
  {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
    ft = 'markdown',
    opts = {
      -- anti_conceal = {
      --   enabled = false,
      -- },
    },
    keys = {
      {
        '<leader>mt',
        '<cmd>RenderMarkdown toggle<cr>',
      },
      {
        '<leader>mp',
        '<cmd>RenderMarkdown preview<cr>',
      },
    }
  }
}
