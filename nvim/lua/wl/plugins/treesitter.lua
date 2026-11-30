return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',

    config = function()
      require('nvim-treesitter').install({
        'c',
        'vim',
        'vimdoc',
        'query',
        'cpp',
        'python',
        'rust',
        'markdown',
        'markdown_inline',
      })

      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      max_lines = 5,
      trim_scope= 'outer',
      mode = 'cursor',
    },
  },
}
