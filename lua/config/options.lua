local opt = vim.opt

-- 编码
opt.encoding = "utf-8"
opt.fileencodings = { "utf-8", "gbk", "gb2312", "gb18030", "latin1" }

-- 外观
opt.number = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.laststatus = 2
opt.ruler = true
opt.showcmd = true
opt.showmode = false
opt.wildmenu = true
opt.wildmode = "longest:full,full"
opt.termguicolors = true

-- 缩进
opt.autoindent = true
opt.smartindent = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.softtabstop = 2
opt.expandtab = true

-- 搜索
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- 编辑体验
opt.backspace = "indent,eol,start"
opt.scrolloff = 5
opt.sidescrolloff = 5
opt.wrap = true
opt.linebreak = true
opt.hidden = true
opt.autoread = true
opt.confirm = true
opt.mouse = "a"
opt.clipboard = "unnamed"
opt.ttimeoutlen = 50

-- 性能
opt.lazyredraw = true
opt.ttyfast = true

-- 文件管理
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.undodir = vim.fn.expand("~/.vim/undodir")

-- 分屏
opt.splitbelow = true
opt.splitright = true

-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Neovide
if vim.g.neovide then
  vim.o.guifont = "JetBrains Mono:h14"
  vim.g.neovide_line_height = 1.5
  vim.g.neovide_opacity = 0.8

  local map = vim.keymap.set
  -- Cmd+C 复制（visual 模式）
  map("v", "<D-c>", '"+y')
  -- Cmd+V 粘贴（所有模式）
  map("n", "<D-v>", '"+p')
  map("v", "<D-v>", '"+p')
  map("i", "<D-v>", '<C-r>+')
  map("c", "<D-v>", '<C-r>+')
  map("t", "<D-v>", function()
    local content = vim.fn.getreg("+")
    vim.api.nvim_feedkeys(content, "t", false)
  end)
end
