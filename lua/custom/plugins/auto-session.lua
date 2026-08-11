vim.pack.add { 'https://github.com/rmagatti/auto-session.git' }

require('auto-session').setup {
  -- Automatically save the session when you exit Neovim
  auto_save = true,

  -- Automatically restore the session when you open Neovim in a directory
  auto_restore = true,

  -- Automatically create new sessions for new directories
  auto_create = true,

  -- Directories where you NEVER want it to save a session
  -- (prevents massive sessions if you accidentally open Neovim in your home folder)
  suppressed_dirs = { '~/', '~/Downloads', '/' },

  -- FIX FOR NEO-TREE:
  -- Don't save a session if neo-tree is the only thing open
  bypass_session_save_filetypes = { 'neo-tree' },

  -- Close neo-tree before saving the layout
  pre_save_cmds = { 'Neotree close' },

  -- Open neo-tree again after the layout is restored
  post_restore_cmds = { 'Neotree show' },
}

vim.o.sessionoptions = 'blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions'
