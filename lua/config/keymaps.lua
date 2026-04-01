-- keymaps.lua

local map = vim.keymap.set

-- 禁用方向键，强迫使用 hjkl（可选）
map("n", "<Up>", "<Nop>")
map("n", "<Down>", "<Nop>")
map("n", "<Left>", "<Nop>")
map("n", "<Right>", "<Nop>")

-- 保存文件
map("n", "<C-s>", ":w<CR>", { desc = "Save file" })
map("i", "<C-s>", "<Esc>:w<CR>", { desc = "Save file" })

-- 退出 Neovim
map("n", "<C-q>", ":qa<CR>", { desc = "Quit all" })

-- 全选
map("n", "<C-a>", "ggVG", { desc = "Select all" })
map("i", "<C-a>", "<Esc>ggVG", { desc = "Select all" })

-- 复制/剪切/粘贴（使用系统剪贴板）
map({ "n", "v" }, "<C-c>", '"+y', { desc = "Copy to clipboard" })
map({ "n", "v" }, "<C-x>", '"+d', { desc = "Cut to clipboard" })
map({ "n", "v" }, "<C-v>", '"+p', { desc = "Paste from clipboard" })

-- 窗口管理
map("n", "<leader>wv", "<C-w>v", { desc = "Split vertically" })
map("n", "<leader>ws", "<C-w>s", { desc = "Split horizontally" })
map("n", "<leader>wc", "<C-w>c", { desc = "Close window" })
map("n", "<leader>wo", "<C-w>o", { desc = "Close other windows" })
map("n", "<leader>wh", "<C-w>h", { desc = "Focus left window" })
map("n", "<leader>wj", "<C-w>j", { desc = "Focus down window" })
map("n", "<leader>wk", "<C-w>k", { desc = "Focus up window" })
map("n", "<leader>wl", "<C-w>l", { desc = "Focus right window" })

-- 标签页管理
map("n", "<leader>tn", ":tabnew<CR>", { desc = "New tab" })
map("n", "<leader>tc", ":tabclose<CR>", { desc = "Close tab" })
map("n", "<leader>to", ":tabonly<CR>", { desc = "Close other tabs" })
map("n", "<leader>th", ":tabprevious<CR>", { desc = "Previous tab" })
map("n", "<leader>tl", ":tabnext<CR>", { desc = "Next tab" })

-- 快速清除搜索高亮
map("n", "<Esc>", ":noh<CR>", { desc = "Clear search highlight" })

-- 重新加载配置
map("n", "<leader>rv", ":source $MYVIMRC<CR>", { desc = "Reload config" })

-- 终端
map("n", "<leader>tt", ":ToggleTerm<CR>", { desc = "Toggle terminal" })
map("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- 我自己加的功能 ---------------------------------------------------------------

-- 输入模式按 jj 快速退出到普通模式（替代 ESC）
map("i", "jj", "<Esc>", { desc = "输入模式快速ESC" })

-- 输入模式：Alt + h 跳行首，Alt + l 跳行尾（和 hjkl 逻辑一致）
map("i", "<A-h>", "<Esc>I", { desc = "输入模式跳行首" })
map("i", "<A-l>", "<Esc>A", { desc = "输入模式跳行尾" })

-- 输入模式 ;; → 行尾加分号并换行
map("i", ";;", function()
  vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<Esc>A;<CR>", true, false, true))
end, { desc = "行尾加分号并换行" })

-- 输入模式 ;;; → 纯输入 ;;（不触发自动换行，解决冲突）
map("i", ";;;", ";;", {
  desc = "纯输入两个分号 ;;",
  noremap = true,
  silent = true
})

-- 输入模式 ,, → 行尾加逗号并换行  <-- 新加的！
map("i", ",,", function()
  vim.fn.feedkeys(vim.api.nvim_replace_termcodes("<Esc>A,<CR>", true, false, true))
end, { desc = "行尾加逗号并换行" })






