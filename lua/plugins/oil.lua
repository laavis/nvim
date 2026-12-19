return {
  { -- Oil
    'stevearc/oil.nvim',
    config = function()
      -- Absolute paths that should be treated as "monorepo roots" when yanking
      -- with `gY`. The yanked path will be relative to the first matching root.
      -- Add more entries as needed (e.g. '~/dev/hox', '~/work/some-monorepo').
      local monorepo_roots = {
        '~/dev/hox',
      }

      local function yank_monorepo_relative()
        local oil = require('oil')
        local entry = oil.get_cursor_entry()
        local dir = oil.get_current_dir()
        if not entry or not dir then
          vim.notify('oil: no entry under cursor', vim.log.levels.WARN)
          return
        end
        local full = dir .. entry.name
        if entry.type == 'directory' then
          full = full:gsub('/$', '')
        end

        local result, label
        for _, root in ipairs(monorepo_roots) do
          local abs = vim.fn.fnamemodify(vim.fn.expand(root), ':p'):gsub('/$', '')
          if full == abs or full:sub(1, #abs + 1) == abs .. '/' then
            local rel = full:sub(#abs + 2)
            if rel == '' then
              rel = vim.fn.fnamemodify(abs, ':t')
            end
            result = rel
            label = 'monorepo(' .. vim.fn.fnamemodify(abs, ':t') .. ')'
            break
          end
        end
        if not result then
          result = vim.fn.fnamemodify(full, ':.')
          label = 'cwd'
        end

        vim.fn.setreg('"', result)
        vim.fn.setreg('+', result)
        vim.fn.setreg('*', result)
        vim.notify('Yanked [' .. label .. ']: ' .. result)
      end

      require('oil').setup {
        columns = { 'icon' },
        keymaps = {
          ['<C-h>'] = false,
          ['<M-h>'] = 'actions.select_split',
          ['q'] = 'actions.close',
          ['Y'] = {
            callback = yank_monorepo_relative,
            desc = 'Yank path relative to nearest monorepo root (fallback: cwd)',
            mode = 'n',
          },
          ['gY'] = { 'actions.yank_entry', opts = { modify = ':.' } },
        },
        view_options = { show_hidden = true },
        lsp_file_methods = {
          enabled = false,
        },
      }

      vim.keymap.set('n', '<leader>-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })
      vim.keymap.set('n', '-', require('oil').toggle_float, { desc = 'Open parent directory' })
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
