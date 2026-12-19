return {
  {
    'styled-components/vim-styled-components',
    branch = 'main',
    ft = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
  },
  { -- Terminal in nvim
    'akinsho/toggleterm.nvim',
    version = '*',
    config = function()
      require('toggleterm').setup {
        size = function(term)
          if term.direction == 'horizontal' then
            return 15
          elseif term.direction == 'vertical' then
            return vim.o.columns * 0.4
          end
        end,
        shade_terminals = true,
        persist_size = true,
        persist_mode = true,
        open_mapping = [[<C-\>]], -- Default keybinding to toggle
        direction = 'horizontal',
        close_on_exit = true, -- Close terminals when the process exits
      }

      -- Automatically close all terminals when exiting Neovim
      vim.api.nvim_create_autocmd('VimLeavePre', {
        callback = function()
          require('toggleterm').toggle_all()
        end,
      })

      vim.keymap.set('n', '<leader>tv', ':ToggleTerm direction=vertical<CR>', { desc = 'Vertical Split Terminal' })

      local Terminal = require('toggleterm.terminal').Terminal
      local scooter_term = nil

      -- Open existing scooter terminal if one is available, otherwise create a new one
      local function open_scooter()
        if not scooter_term then
          scooter_term = Terminal:new {
            cmd = 'scooter',
            direction = 'float',
            close_on_exit = true,
            on_exit = function()
              scooter_term = nil
            end,
          }
        end
        scooter_term:open()
      end

      -- Called by scooter to open the selected file at the correct line from the scooter search list
      _G.EditLineFromScooter = function(file_path, line)
        if scooter_term and scooter_term:is_open() then
          scooter_term:close()
        end

        local current_path = vim.fn.expand '%:p'
        local target_path = vim.fn.fnamemodify(file_path, ':p')

        if current_path ~= target_path then
          vim.cmd.edit(vim.fn.fnameescape(file_path))
        end

        vim.api.nvim_win_set_cursor(0, { line, 0 })
      end

      -- Opens scooter with the search text populated by the `search_text` arg
      _G.OpenScooterSearchText = function(search_text)
        if scooter_term and scooter_term:is_open() then
          scooter_term:close()
        end

        local escaped_text = vim.fn.shellescape((search_text:gsub('\r?\n', ' ')))
        scooter_term = Terminal:new {
          cmd = 'scooter --search-text ' .. escaped_text,
          direction = 'float',
          close_on_exit = true,
          on_exit = function()
            scooter_term = nil
          end,
        }
        scooter_term:open()
      end

      -- <leader>S: <leader>s is Telescope's search prefix
      vim.keymap.set('n', '<leader>S', open_scooter, { desc = 'Find & replace (scooter)' })

      vim.keymap.set('x', '<leader>S', function()
        local lines = vim.fn.getregion(vim.fn.getpos 'v', vim.fn.getpos '.', { type = vim.fn.mode() })
        vim.api.nvim_feedkeys(vim.keycode '<Esc>', 'nx', false)
        OpenScooterSearchText(table.concat(lines, '\n'))
      end, { desc = 'Find & replace selection (scooter)' })
    end,
  },
}
