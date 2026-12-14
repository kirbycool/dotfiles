vim.g.mapleader = ","

-- vimwiki
vim.g.vimwiki_list = {
  {
    path = "~/vimwiki/",
    syntax = "markdown",
    ext = "md",
  },
}

vim.pack.add({
  "https://github.com/nvim-lualine/lualine.nvim",
  "https://github.com/jiangmiao/auto-pairs",
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/machakann/vim-sandwich",
  "https://github.com/tpope/vim-eunuch",
  "https://github.com/tpope/vim-fugitive",
  "https://github.com/tpope/vim-rhubarb",
  { src = "https://github.com/vimwiki/vimwiki", version = "dev" },

  -- Treesitter stuff
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },

  -- Autocomplete/lsp stuff
  "https://github.com/neovim/nvim-lspconfig",
  "https://github.com/williamboman/mason.nvim",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },

  "https://github.com/nvimtools/none-ls.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvimtools/none-ls-extras.nvim",
})

require("blink.cmp").setup({
  keymap = {
    preset = "default",

    ["<S-Tab>"] = { "select_prev", "fallback" },
    ["<Tab>"] = { "select_next", "fallback" },
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer" },

    providers = {
      -- Lsp is slow on mono repo. Buffer is usually good enough.
      lsp = { async = true },
    },
  },

  completion = {
    list = {
      selection = { preselect = false, auto_insert = true },
    },

    menu = {
      draw = {
        columns = {
          { "label", "label_description", gap = 1 },
          { "kind" },
        },
      },
    },
  },
})

-- Load other config files
require("lsp")

vim.cmd("filetype plugin on")
vim.cmd("syntax enable")

vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.incsearch = false
vim.o.showmode = false
vim.o.hidden = true
vim.o.exrc = true

vim.wo.number = true
vim.wo.signcolumn = "yes"
vim.wo.foldmethod = "expr"
vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

-- Use the system clipboard for everything
vim.cmd("set clipboard+=unnamedplus")

vim.g.netrw_liststyle = 3

-- Colors
vim.o.termguicolors = false
vim.cmd.colorscheme("term16")

--
-- Mappings
--

-- Move screen lines
vim.keymap.set("n", "j", "gj")
vim.keymap.set("n", "k", "gk")
vim.keymap.set("v", "j", "gj")
vim.keymap.set("v", "j", "gj")

-- buffer navigation
vim.keymap.set("n", "<leader>h", ":bn<CR>")
vim.keymap.set("n", "<leader>l", ":bp<CR>")
vim.keymap.set("n", "<leader>j", ":b#<CR>")

vim.keymap.set("n", "<leader>)", ":colorscheme onelight<CR>")
vim.keymap.set("n", "<leader>(", ":colorscheme onedark<CR>")

-- Copy current filename to clipboard
vim.keymap.set("n", "<leader>cf", ":let @* = expand('%')<CR>")

-- Workaround for kines<C-W><C-L>is keyboard. Should probably remap on the hardware
vim.keymap.set("n", "<PageUp>", "<ESC>")
vim.keymap.set("i", "<PageUp>", "<ESC>")
vim.keymap.set("v", "<PageUp>", "<ESC>")
vim.keymap.set("o", "<PageUp>", "<ESC>")
vim.keymap.set("c", "<PageUp>", "<C-c>")

--
-- treesitter
--
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(args)
    if args.data.spec.name == "nvim-treesitter" and args.data.kind ~= "delete" then
      vim.cmd("TSUpdate")
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
  callback = function(ev)
    if vim.treesitter.get_parser(ev.buf) then
      vim.treesitter.start(ev.buf)
    end
  end,
})

--
-- Plugin settings
--

-- fzf-lua
local fzf = require("fzf-lua")
fzf.setup({
  files = {
    git_icons = false,
  },
  grep = {
    actions = {
      ["ctrl-g"] = false,
      ["alt-g"] = fzf.actions.grep_lgrep,
    },
  },
})
vim.keymap.set("n", "<leader>f", fzf.files)
vim.keymap.set("n", "<leader>b", fzf.buffers)
vim.keymap.set("n", "<leader>/", fzf.live_grep)
vim.keymap.set("n", "<leader>e", fzf.diagnostics_document)
vim.keymap.set("n", "gd", fzf.lsp_definitions)
vim.keymap.set("n", "gD", fzf.lsp_typedefs)
vim.keymap.set("n", "gr", fzf.lsp_references)

-- lualine
local term = {
  dark_red = 1,
  dark_green = 2,
  dark_yellow = 3,
  dark_blue = 4,
  dark_magenta = 5,
  dark_cyan = 6,
  dark_gray = 8,
  white = 15,
}

local lualine_theme = {
  normal = {
    a = { fg = term.white, bg = term.dark_blue, gui = "bold" },
    b = { fg = "None", bg = "None" },
    c = { fg = "None", bg = "None" },
  },
  insert = { a = { fg = term.white, bg = term.dark_green, gui = "bold" } },
  visual = { a = { fg = term.white, bg = term.dark_magenta, gui = "bold" } },
  replace = { a = { fg = term.white, bg = term.dark_red, gui = "bold" } },
  command = { a = { fg = term.white, bg = term.dark_yellow, gui = "bold" } },
  terminal = { a = { fg = term.white, bg = term.dark_cyan, gui = "bold" } },
  inactive = {
    a = { fg = term.dark_gray, bg = "None", gui = "bold" },
    b = { fg = "None", bg = "None" },
    c = { fg = term.dark_gray, bg = "None" },
  },
}

require("lualine").setup({
  options = { theme = lualine_theme },
  sections = {
    lualine_a = { "mode" },
    lualine_b = {
      "branch",
      {
        "diagnostics",
        diagnostics_color = {
          error = { fg = term.dark_red },
          warn = { fg = term.dark_yellow },
          info = { fg = term.dark_cyan },
          hint = { fg = term.dark_blue },
        },
      },
    },
    lualine_c = { { "filename", path = 1 } },
    lualine_x = {},
    lualine_y = {},
    lualine_z = { "location" },
  },
})

-- Fugitive
-- Copy github links to clipboard
vim.keymap.set("n", "<leader>gl", ":.GBrowse!<CR><CR>")
vim.keymap.set("v", "<leader>gl", ":'<,'>Gbrowse!<CR>")
