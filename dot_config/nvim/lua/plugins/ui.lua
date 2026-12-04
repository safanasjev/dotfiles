return {

  -- Icons
  { 'nvim-tree/nvim-web-devicons', lazy = true },

  -- Colorscheme
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 1000, -- load before everything else
    opts = {
      style = 'night',
      styles = {
        comments = { italic = false },
        keywords = { italic = false },
        floats = 'transparent',
      },
    },
    config = function(_, opts)
      require('tokyonight').setup(opts)
      vim.cmd.colorscheme 'tokyonight'
    end,
  },

  -- Statusline
  {
    'nvim-lualine/lualine.nvim',
    event = 'VeryLazy',
    opts = {
      options = {
        theme = 'tokyonight',
        icons_enabled = true,
        component_separators = '|',
        section_separators = '',
      },
    },
  },

  -- LSP status updates
  {
    'j-hui/fidget.nvim',
    event = 'VeryLazy',
    opts = {},
  },

  -- Indentation guides
  {
    'lukas-reineke/indent-blankline.nvim',
    main = 'ibl',
    event = { 'BufReadPre', 'BufNewFile' },
    ---@module "ibl"
    ---@type ibl.config
    opts = {},
  },

  -- Show keymaps
  {
    'folke/which-key.nvim',
    event = 'VeryLazy',
    opts = {
      delay = 0,
      icons = {
        rules = {
          { pattern = 'git', icon = '󰊢', color = 'red' },
        },
      },
      spec = {
        { '<leader>f', group = 'Find', mode = { 'n', 'v' } },
        { '<leader>g', group = 'Git', mode = { 'n', 'v' } },
        { '<leader>ff', group = 'Files', mode = { 'n', 'v' }, icon = { icon = '', color = 'green' } },
        { '<leader>fa', group = 'All Files', mode = { 'n', 'v' }, icon = { icon = '', color = 'green' } },
        { '<leader>f.', group = 'Recent Files', mode = { 'n', 'v' }, icon = { icon = '', color = 'green' } },
        { '<leader>gh', group = 'Git Hunk', mode = { 'n', 'v' }, icon = { icon = '󰊢', color = 'orange' } },
        { '<leader>d', group = 'Debug and Diagnostics', mode = { 'n' }, icon = '󰒓' },
        {
          '<leader>l',
          group = 'LSP',
          mode = { 'n' },
          icon = function() return { cat = 'filetype', name = vim.bo.filetype } end,
        },
        { '<leader>;', group = 'Repeat Last Command', icon = '󰑓' },
        { '<leader>t', group = 'Toggle' },
        { '][', desc = 'Next Section Start' },
        { ']]', desc = 'Next Section End' },
        { '[[', desc = 'Previous Section Start' },
        { '[]', desc = 'Previous Section End' },
      },
    },
  },
}
