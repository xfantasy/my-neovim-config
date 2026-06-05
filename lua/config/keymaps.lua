local map = vim.keymap.set

-- 快速保存/退出
map("n", "<leader>w", "<cmd>w<cr>")
map("n", "<leader>q", "<cmd>q<cr>")

-- 分屏导航
map("n", "<S-h>", "<C-w>h")
map("n", "<S-j>", "<C-w>j")
map("n", "<S-k>", "<C-w>k")
map("n", "<S-l>", "<C-w>l")

-- 取消搜索高亮
map("n", "<leader><space>", "<cmd>nohlsearch<cr>")

-- 快速移动行
map("v", "J", ":m '>+1<cr>gv=gv")
map("v", "K", ":m '<-2<cr>gv=gv")

-- 保持视觉模式缩进
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Buffer 切换
map("n", "<leader>bn", "<cmd>bnext<cr>")
map("n", "<leader>bp", "<cmd>bprevious<cr>")
map("n", "<leader>bd", "<cmd>bdelete<cr>")

-- Y 行为与 D/C 一致
map("n", "Y", "y$")

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>")
map("n", "<leader>fp", "<cmd>Telescope projects<cr>")
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>")

-- Neo-tree
map("n", "<leader>e", "<cmd>Neotree toggle<cr>")

-- Claude Code 终端
local claude_buf = nil
local function toggle_claude()
  if claude_buf and vim.api.nvim_buf_is_valid(claude_buf) then
    local wins = vim.fn.win_findbuf(claude_buf)
    if #wins > 0 then
      vim.api.nvim_win_close(wins[1], true)
      return
    end
    vim.cmd("botright split | resize 15")
    vim.api.nvim_win_set_buf(0, claude_buf)
    vim.cmd("startinsert")
    return
  end
  vim.cmd("botright new | resize 15")
  vim.fn.termopen("claude", {
    env = { ANTHROPIC_API_KEY = vim.NIL },
    on_exit = function() claude_buf = nil end,
  })
  claude_buf = vim.api.nvim_get_current_buf()
  vim.cmd("startinsert")
end

map("n", "<C-\\>", toggle_claude)
map("i", "<C-\\>", toggle_claude)
map("v", "<C-\\>", toggle_claude)
map("t", "<C-\\>", function()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true), "n", false)
  toggle_claude()
end)

-- 进入终端 buffer 时自动切换到 insert 模式
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "term://*",
  callback = function()
    if vim.bo.buftype == "terminal" then
      vim.cmd("startinsert")
    end
  end,
})

-- 终端模式下 Esc 退回普通模式
map("t", "<Esc>", "<C-\\><C-n>")

-- Cmd+Click 跳转到定义（macOS terminal 下为 Ctrl+Click）
map("n", "<C-LeftMouse>", "<LeftMouse><cmd>lua vim.lsp.buf.definition()<cr>")
-- Cmd+] / Ctrl+] 跳转到定义（备选键盘方式）
map("n", "<C-]>", vim.lsp.buf.definition)
-- Ctrl+t / Cmd+[ 跳回上一个位置
map("n", "<C-t>", "<cmd>pop<cr>")
