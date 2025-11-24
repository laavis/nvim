local ls = require 'luasnip'
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require('luasnip.extras').rep -- To repeat insert values

ls.add_snippets('typescriptreact', {
  s('comp', {
    t { "import styled from 'styled-components';", '', '' },
    t 'export type T',
    i(1, 'ComponentName'), -- First input node for the component name
    t 'Props = {};',
    t { '', '', 'const Root = styled.div``;', '', '' },
    t 'export const ',
    rep(1), -- Reuse the first input for the component name
    t ' = ({ ...props }: T',
    rep(1), -- Reuse the same input for `TNameProps`
    t 'Props) => {',
    t { '', '  return <Root {...props}>' },
    i(2, 'code'), -- Insert node for inner content
    t { '</Root>;', '};' },
  }),
  s('ctx', {
    t { "import constate from 'constate';", '', '' },
    t { 'export const [' },
    i(1, 'name'),
    t { 'ContextProvider, use' },
    rep(1),
    t { 'Context] = constate(() => {})' },
  }),
  s('ctxtype', {
    t { "import constate from 'constate';", '', '' },
    t { 'type T' },
    i(1, 'name'),
    t { 'Props = {};', '', '' },
    t { 'export const [' },
    rep(1),
    t { 'ContextProvider, use' },
    rep(1),
    t { 'Context] = constate(({} : T' },
    rep(1),
    t { 'Props) => {})' },
  }),
  s('story', {
    t { "import type { Meta, StoryObj } from '@storybook/react';", '' },
    t { 'import { ' },
    i(1, 'Button'),
    t { " } from './" },
    rep(1),
    t { "';", '', '' },
    t { 'const meta = {', '  component: ' },
    rep(1),
    t { ',', '} satisfies Meta<typeof ' },
    rep(1),
    t { '>;', '', '' },
    t { 'export default meta;', 'type TStory = StoryObj<typeof meta>;', '', '' },
    t { 'export const ' },
    i(2, 'Default'),
    t { ': TStory = {', '  args: {},', '};' },
  }),
})
