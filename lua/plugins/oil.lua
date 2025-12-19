return {
  { -- Oil
    'stevearc/oil.nvim',
    config = function()
      require('oil').setup {
        columns = { 'icon' },
        keymaps = {
          ['<C-h>'] = false,
          ['<M-h>'] = 'actions.select_split',
          ['q'] = 'actions.close', -- Add this line to close oil with "q"
          ['Y'] = { 'actions.yank_entry', opts = { modify = ':.' } }, -- Copy relative path
        },
        view_options = { show_hidden = true },

        -- Open parent directory in current window
        vim.keymap.set('n', '<leader>-', '<CMD>Oil<CR>', { desc = 'Open parent directory' }),
        -- Open parent directory in floating window
        vim.keymap.set('n', '-', require('oil').toggle_float, { desc = 'Open parent directory' }),
      }
    end,
  },
  {
    'skardyy/neo-img',
    build = ':NeoImg Install',
    config = function()
      require('neo-img').setup {
        supported_extensions = {
          png = true,
          jpg = true,
          jpeg = true,
          tiff = true,
          tif = true,
          svg = true,
          webp = true,
          bmp = true,
          gif = true, -- static only
          docx = true,
          xlsx = true,
          pdf = true,
          pptx = true,
          odg = true,
          odp = true,
          ods = true,
          odt = true,
        },

        ----- Important ones -----
        size = '80%', -- size of the image in percent
        center = true, -- rather or not to center the image in the window
        ----- Important ones -----

        auto_open = true, -- Automatically open images when buffer is loaded
        oil_preview = true, -- changes oil preview of images too
        backend = 'auto', -- auto / kitty / iterm / sixel
        resizeMode = 'Fit', -- Fit / Stretch / Crop
        offset = '2x3', -- that exmp is 2 cells offset x and 3 y.
        ttyimg = 'local', -- local / global
      }
    end,
  },
}
