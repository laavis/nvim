-- nvim-treesitter `main` branch (Neovim 0.12+). It only installs parsers and queries;
-- highlighting, folds and indent are switched on per buffer below.
-- Needs the tree-sitter CLI (`brew install tree-sitter-cli`) and a C compiler.
local parsers = {
  'bash',
  'c',
  'css',
  'diff',
  'glsl',
  'html',
  'javascript',
  'json',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'rust',
  'scss',
  'starlark',
  'styled',
  'toml',
  'tsx',
  'typescript',
  'vim',
  'vimdoc',
}

return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false, -- the plugin does not support lazy-loading
    build = ':TSUpdate',
    config = function()
      local ts = require 'nvim-treesitter'
      ts.install(parsers)

      local available = {}
      for _, lang in ipairs(ts.get_available()) do
        available[lang] = true
      end

      vim.api.nvim_create_autocmd('FileType', {
        group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
        callback = function(event)
          local lang = vim.treesitter.language.get_lang(event.match)
          if not lang then
            return
          end

          local function start()
            if not vim.api.nvim_buf_is_valid(event.buf) or not pcall(vim.treesitter.start, event.buf, lang) then
              return false
            end
            vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            return true
          end

          -- Replaces the old `auto_install`: fetch a missing parser, then start it.
          if not start() and available[lang] then
            ts.install(lang):await(function()
              vim.schedule(start)
            end)
          end
        end,
      })
    end,
  },
}
