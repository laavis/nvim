-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.filetype.add {
  filename = {
    ['BUILD'] = 'starlark',
    ['BUILD.bazel'] = 'starlark',
    ['WORKSPACE'] = 'starlark',
    ['WORKSPACE.bazel'] = 'starlark',
    ['MODULE.bazel'] = 'starlark',
  },
  extension = {
    bzl = 'starlark',
    vert = 'glsl',
    frag = 'glsl',
    geom = 'glsl',
    comp = 'glsl',
    tesc = 'glsl',
    tese = 'glsl',
    glsl = 'glsl',
    vs = 'glsl',
    fs = 'glsl',
    gs = 'glsl',
    vsh = 'glsl',
    fsh = 'glsl',
    gsh = 'glsl',
    vshader = 'glsl',
    fshader = 'glsl',
    gshader = 'glsl',
  },
}

require 'core.options'
require 'core.keymaps'
require 'core.autocommands'

require 'plugins'
require 'snippets'

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
