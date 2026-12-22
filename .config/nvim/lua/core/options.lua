local opt = vim.opt

local ok, notify = pcall(require, "notify")
if ok then
  vim.notify = notify
end

-- Setup colorscheme
local ok, err = pcall(function()
  local colorscheme = "catppuccin-mocha"

  vim.g.diagnostic_sings = {
    error = " ", 
    warn = " ", 
    info = " ", 
    hint = " "
  }

  opt.termguicolors = true
end)

if not ok then
  print(err)
end

vim.o.spell = true
vim.o.spelllang = 'en,uk,ru'

-- Cyrillic keyboard layout
local langmap_keys = {
  'ёЁ;`~', '№;#',
  'йЙ;qQ', 'цЦ;wW', 'уУ;eE', 'кК;rR', 'еЕ;tT', 'нН;yY', 'гГ;uU', 'шШ;iI', 'щЩ;oO', 'зЗ;pP', 'хХ;[{', 'ъЪ;]}',
  'фФ;aA', 'ыЫ;sS', 'вВ;dD', 'аА;fF', 'пП;gG', 'рР;hH', 'оО;jJ', 'лЛ;kK', 'дД;lL', [[жЖ;\;:]], [[эЭ;'\"]],
  'яЯ;zZ', 'чЧ;xX', 'сС;cC', 'мМ;vV', 'иИ;bB', 'тТ;nN', 'ьЬ;mM', [[бБ;\,<]], 'юЮ;.>',
}
vim.o.langmap = table.concat(langmap_keys, ',')

opt.encoding = "utf-8"
opt.swapfile = false
opt.clipboard = "unnamedplus"
vim.opt.modeline = false

opt.number = true
opt.relativenumber = true

vim.g.lsp_path = os.getenv("HOME") .. "/.local/share/nvim/mason/bin/" 
-- vim.lsp.set_log_level("debug")
vim.g.mapleader = ","

opt.list = true
opt.listchars = {multispace = "·", tab = "⬄ "}

opt.splitbelow = true
opt.splitright = true

opt.undofile = true

opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.mouse = "a"

vim.ui.enable = false
