return {
  'LukasPietzschmann/telescope-tabs',
  config = function()
    require('telescope').load_extension 'telescope-tabs'
    require('telescope-tabs').setup {
      -- Your custom config :^)
      vim.keymap.set('n', '<leader>st', ':Telescope telescope-tabs list_tabs<CR>', { desc = '[S]earch Tabs' }),
      vim.keymap.set('n', '<leader><tab>', '<cmd>lua require("telescope-tabs").go_to_previous()<CR>', { desc = 'Previous [Tab]' }),
      vim.keymap.set('n', '<leader>tn', ':tabnew<CR>', { desc = '[N]ew tab' })
    }
  end,
  dependencies = { 'nvim-telescope/telescope.nvim' },
}
