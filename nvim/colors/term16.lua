vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "term16"

local c = {
  black = 0,
  dark_red = 1,
  dark_green = 2,
  dark_yellow = 3,
  dark_blue = 4,
  dark_magenta = 5,
  dark_cyan = 6,
  gray = 7,
  dark_gray = 8,
  red = 9,
  green = 10,
  yellow = 11,
  blue = 12,
  magenta = 13,
  cyan = 14,
  white = 15,
}

local groups = {
  Normal = {},
  Comment = { ctermfg = c.dark_gray },
  Conceal = { ctermfg = c.dark_gray },
  Folded = { ctermfg = c.dark_gray, bold = true },
  LineNr = { ctermfg = c.dark_gray },
  Pmenu = { ctermfg = c.white, ctermbg = c.black },
  PmenuSel = { ctermfg = c.black, ctermbg = c.gray },
  Title = { ctermfg = c.dark_green },

  Visual = { reverse = true },
  Search = { ctermfg = c.black, ctermbg = c.dark_yellow },
  CurSearch = { reverse = true, bold = true },
  IncSearch = { reverse = true, bold = true },

  Constant = { ctermfg = c.dark_yellow },
  Function = { ctermfg = c.blue },
  Identifier = {},
  Keyword = { ctermfg = c.magenta },
  Operator = { ctermfg = c.cyan },
  Special = { ctermfg = c.dark_yellow },
  Statement = { ctermfg = c.magenta },
  String = { ctermfg = c.dark_green },
  Type = { ctermfg = c.yellow },

  Directory = { ctermfg = c.dark_cyan },
  Error = { ctermfg = c.black, ctermbg = c.dark_red },
  ErrorMsg = { ctermfg = c.dark_red },
  ModeMsg = { ctermfg = c.dark_green },
  MoreMsg = { ctermfg = c.dark_cyan },
  OkMsg = { ctermfg = c.dark_green },
  Question = { ctermfg = c.dark_cyan },
  QuickFixLine = { ctermfg = c.dark_cyan },
  WarningMsg = { ctermfg = c.dark_yellow },

  Added = { ctermfg = c.dark_green },
  Changed = { ctermfg = c.dark_cyan },
  Removed = { ctermfg = c.dark_red },
  DiffAdd = { ctermfg = c.black, ctermbg = c.dark_green },
  DiffDelete = { ctermfg = c.dark_red },
  DiffText = { ctermfg = c.black, ctermbg = c.dark_cyan },

  DiagnosticError = { ctermfg = c.dark_red },
  DiagnosticWarn = { ctermfg = c.dark_yellow },
  DiagnosticInfo = { ctermfg = c.dark_cyan },
  DiagnosticHint = { ctermfg = c.dark_blue },
  DiagnosticOk = { ctermfg = c.dark_green },

  ["@tag.attribute"] = { ctermfg = c.dark_red },
  ["@variable"] = { link = "Identifier" },
  ["@variable.member"] = { ctermfg = c.dark_red },

  ["@lsp.type.property"] = { ctermfg = c.dark_red },
}

for group, hl in pairs(groups) do
  vim.api.nvim_set_hl(0, group, hl)
end

vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  group = vim.api.nvim_create_augroup("Term16Background", { clear = true }),
  callback = function()
    vim.cmd.colorscheme("term16")
  end,
})
