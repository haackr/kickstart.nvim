vim.pack.add { 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects.git' }
-- 1. Combined Setup
require('nvim-treesitter-textobjects').setup {
  select = {
    lookahead = true,
    selection_modes = {
      ['@parameter.outer'] = 'v',
      ['@function.outer'] = 'V',
    },
    include_surrounding_whitespace = true,
  },
  move = {
    set_jumps = true,
  },
}

-- 2. Selection Keymaps (Intuitive Letters)
-- Functions ('f')
vim.keymap.set(
  { 'x', 'o' },
  'af',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@function.outer', 'textobjects') end,
  { desc = 'Select outer function' }
)
vim.keymap.set(
  { 'x', 'o' },
  'if',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@function.inner', 'textobjects') end,
  { desc = 'Select inner function' }
)

-- Classes ('c')
vim.keymap.set(
  { 'x', 'o' },
  'ac',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@class.outer', 'textobjects') end,
  { desc = 'Select outer class' }
)
vim.keymap.set(
  { 'x', 'o' },
  'ic',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@class.inner', 'textobjects') end,
  { desc = 'Select inner class' }
)

-- Parameters / Arguments ('a')
vim.keymap.set(
  { 'x', 'o' },
  'aa',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@parameter.outer', 'textobjects') end,
  { desc = 'Select outer parameter' }
)
vim.keymap.set(
  { 'x', 'o' },
  'ia',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@parameter.inner', 'textobjects') end,
  { desc = 'Select inner parameter' }
)

-- Assignments ('=')
vim.keymap.set(
  { 'x', 'o' },
  'a=',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@assignment.outer', 'textobjects') end,
  { desc = 'Select outer assignment' }
)
vim.keymap.set(
  { 'x', 'o' },
  'i=',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@assignment.inner', 'textobjects') end,
  { desc = 'Select inner assignment' }
)
vim.keymap.set(
  { 'x', 'o' },
  'l=',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@assignment.lhs', 'textobjects') end,
  { desc = 'Select LHS of assignment' }
)
vim.keymap.set(
  { 'x', 'o' },
  'r=',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@assignment.rhs', 'textobjects') end,
  { desc = 'Select RHS of assignment' }
)

-- Scope ('s')
vim.keymap.set(
  { 'x', 'o' },
  'as',
  function() require('nvim-treesitter-textobjects.select').select_textobject('@local.scope', 'locals') end,
  { desc = 'Select local scope' }
)

-- 3. Movement Keymaps (Using 'f' and 'c' for jumping)
-- Next Starts (lowercase)
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']f',
  function() require('nvim-treesitter-textobjects.move').goto_next_start('@function.outer', 'textobjects') end,
  { desc = 'Next function start' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']c',
  function() require('nvim-treesitter-textobjects.move').goto_next_start('@class.outer', 'textobjects') end,
  { desc = 'Next class start' }
)

-- Next Ends (Capital)
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']F',
  function() require('nvim-treesitter-textobjects.move').goto_next_end('@function.outer', 'textobjects') end,
  { desc = 'Next function end' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']C',
  function() require('nvim-treesitter-textobjects.move').goto_next_end('@class.outer', 'textobjects') end,
  { desc = 'Next class end' }
)

-- Previous Starts (lowercase)
vim.keymap.set(
  { 'n', 'x', 'o' },
  '[f',
  function() require('nvim-treesitter-textobjects.move').goto_previous_start('@function.outer', 'textobjects') end,
  { desc = 'Previous function start' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  '[c',
  function() require('nvim-treesitter-textobjects.move').goto_previous_start('@class.outer', 'textobjects') end,
  { desc = 'Previous class start' }
)

-- Previous Ends (Capital)
vim.keymap.set(
  { 'n', 'x', 'o' },
  '[F',
  function() require('nvim-treesitter-textobjects.move').goto_previous_end('@function.outer', 'textobjects') end,
  { desc = 'Previous function end' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  '[C',
  function() require('nvim-treesitter-textobjects.move').goto_previous_end('@class.outer', 'textobjects') end,
  { desc = 'Previous class end' }
)

-- Other useful jumps
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']d',
  function() require('nvim-treesitter-textobjects.move').goto_next('@conditional.outer', 'textobjects') end,
  { desc = 'Next conditional' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  '[d',
  function() require('nvim-treesitter-textobjects.move').goto_previous('@conditional.outer', 'textobjects') end,
  { desc = 'Previous conditional' }
)
vim.keymap.set(
  { 'n', 'x', 'o' },
  ']o',
  function() require('nvim-treesitter-textobjects.move').goto_next_start({ '@loop.inner', '@loop.outer' }, 'textobjects') end,
  { desc = 'Next loop start' }
)

-- 4. Swap Parameters
vim.keymap.set('n', '<leader>a', function() require('nvim-treesitter-textobjects.swap').swap_next '@parameter.inner' end, { desc = 'Swap parameter next' })
vim.keymap.set(
  'n',
  '<leader>A',
  function() require('nvim-treesitter-textobjects.swap').swap_previous '@parameter.outer' end,
  { desc = 'Swap parameter previous' }
)

-- 5. Repeat Movement Integration
local ts_repeat_move = require 'nvim-treesitter-textobjects.repeatable_move'
vim.keymap.set({ 'n', 'x', 'o' }, ';', ts_repeat_move.repeat_last_move_next, { desc = 'Repeat Treesitter move next' })
vim.keymap.set({ 'n', 'x', 'o' }, ',', ts_repeat_move.repeat_last_move_previous, { desc = 'Repeat Treesitter move previous' })
vim.keymap.set({ 'n', 'x', 'o' }, 'f', ts_repeat_move.builtin_f_expr, { expr = true })
vim.keymap.set({ 'n', 'x', 'o' }, 'F', ts_repeat_move.builtin_F_expr, { expr = true })
vim.keymap.set({ 'n', 'x', 'o' }, 't', ts_repeat_move.builtin_t_expr, { expr = true })
vim.keymap.set({ 'n', 'x', 'o' }, 'T', ts_repeat_move.builtin_T_expr, { expr = true })
