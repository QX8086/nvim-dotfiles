-- options.lua

local opt = vim.opt

-- 行号
opt.number = true          -- 显示行号
opt.relativenumber = true  -- 相对行号（可选）
opt.cursorline = true      -- 高亮当前行

-- 缩进
opt.tabstop = 2            -- Tab 显示宽度（JS/TS 常用 2）
opt.shiftwidth = 2
opt.expandtab = true       -- 空格代替 Tab
opt.autoindent = true
opt.smartindent = true

-- 搜索
opt.ignorecase = true      -- 忽略大小写
opt.smartcase = true       -- 如果搜索包含大写，则区分大小写
opt.incsearch = true       -- 实时搜索
opt.hlsearch = true        -- 高亮搜索结果

-- 外观
opt.termguicolors = true   -- 启用真彩色
opt.background = "dark"    -- 深色背景
opt.signcolumn = "yes"     -- 始终显示符号列（用于 LSP 诊断）

-- 文件编码
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

-- 剪贴板
opt.clipboard = "unnamedplus" -- 使用系统剪贴板（需 Neovim 支持 +clipboard）
                              -- Windows 下通常自带，若无则需安装 win32yank

-- 其他
opt.swapfile = false       -- 关闭 swap 文件
opt.backup = false
opt.undofile = true        -- 开启持久撤销
opt.hidden = true          -- 允许未保存的缓冲区切换
opt.mouse = "a"            -- 启用鼠标
opt.scrolloff = 8          -- 光标上下保留 8 行
opt.sidescrolloff = 8
opt.updatetime = 100       -- 更新时间短，提高响应