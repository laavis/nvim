return {
  { -- Git gud
    'm4xshen/hardtime.nvim',
    dependencies = { 'MunifTanjim/nui.nvim' },
    opts = {
      disabled_filetypes = { 'qf', 'netrw', 'NvimTree', 'lazy', 'mason', 'markdown', 'json', 'text' },
    },
  },
  { -- Vim movement practice game
    'ThePrimeagen/vim-be-good',
  },
}
