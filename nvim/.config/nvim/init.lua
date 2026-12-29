vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.linebreak = true
vim.opt.cursorline = true
vim.opt.scrolloff = 10
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.signcolumn = "yes"

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set('i', '(', '()<Esc>i')
vim.keymap.set('i', '[', '[]<Esc>i')
vim.keymap.set('i', '{', '{}<Esc>i')
vim.keymap.set('i', "'", "''<Esc>i")
vim.keymap.set('i', '"', '""<Esc>i')
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Centers cursor when scrolling down" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Centers cursor when scrolling up" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Centers cursor for next search" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Centers cursor for previous search" })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Moves selected text one down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Moves selected text one up" })
vim.keymap.set('v', '<', '<gv', { desc = "Stays in visual mod after shifting "})
vim.keymap.set('v', '>', '>gv', { desc = "Stays in visual mod after shifting "})

vim.opt.clipboard = 'unnamedplus'
vim.opt.hlsearch = true

vim.keymap.set('n', '<Esc>', ':nohlsearch<CR>')

-- Plugins
vim.pack.add{
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
    { src = 'https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim' },
    { src = 'https://github.com/ThePrimeagen/vim-be-good'},
    { src = 'https://github.com/Weyaaron/nvim-training'}
}

require('mason').setup()
require('mason-lspconfig').setup()
require('mason-tool-installer').setup({
    ensure_installed = {
        "lua_ls",
        "stylua"
    }
})

vim.lsp.config('lua_ls', {
    settings = {
    Lua = {
      runtime = {
        -- Tell the language server which version of Lua you're using
        -- (most likely LuaJIT in the case of Neovim)
        version = 'LuaJIT',
      },
      diagnostics = {
        -- Get the language server to recognize the `vim` global
        globals = {
          'vim',
          'require'
        },
      },
      workspace = {
        -- Make the server aware of Neovim runtime files
        library = vim.api.nvim_get_runtime_file("", true),
      },
      -- Do not send telemetry data containing a randomized but unique identifier
      telemetry = {
        enable = false,
      },
    },
  },
})
