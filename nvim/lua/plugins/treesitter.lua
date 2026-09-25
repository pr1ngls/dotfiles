return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = "main",
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').install { 'cpp', 'latex', 'lua', 'markdown', 'c' }
    end
  },
}
