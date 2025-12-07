return {
  'ThePrimeagen/harpoon',
  dependencies = { 'nvim-lua/plenary.nvim' },
  config = function()
    local mark = require('harpoon.mark')
    local ui = require('harpoon.ui')

    vim.keymap.set('n', '<leader>ha', mark.add_file, { desc = '[A]dd file' })
    vim.keymap.set('n', '<leader>hr', mark.rm_file, { desc = '[R]emove file' })
    vim.keymap.set('n', '<leader>hh', ui.toggle_quick_menu, { desc = 'Open [H]arpoon' })
    vim.keymap.set("n", "<leader>h1", function() ui.nav_file(1) end, { desc = 'Harpoon [1]' })
    vim.keymap.set("n", "<leader>h2", function() ui.nav_file(2) end, { desc = 'Harpoon [2]' })
    vim.keymap.set("n", "<leader>h3", function() ui.nav_file(3) end, { desc = 'Harpoon [3]' })
  end
}
