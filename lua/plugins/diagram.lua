return {
  {
    '3rd/diagram.nvim',
    dependencies = {
      {
        '3rd/image.nvim',
        opts = {
          processor = 'magick_cli', -- avoid the magick luarock
          max_width_window_percentage = 100,
          max_height_window_percentage = 80,
        },
      },
    },
    opts = {
      events = {
        render_buffer = { 'InsertLeave', 'BufWinEnter', 'TextChanged' },
        clear_buffer = { 'BufLeave' },
      },
      renderer_options = {
        mermaid = {
          background = nil,
          theme = nil,
          scale = 5,
          width = nil,
          height = nil,
          cli_args = { '-p', vim.fn.stdpath 'config' .. '/puppeteer-config.json' },
        },
        plantuml = { charset = nil, cli_args = nil },
        d2 = {
          theme_id = nil,
          dark_theme_id = nil,
          scale = nil,
          layout = nil,
          sketch = nil,
          cli_args = nil,
        },
        gnuplot = { size = nil, font = nil, theme = nil, cli_args = nil },
      },
    },
  },
}
