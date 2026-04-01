-- init.lua
-- 官方规范：最先设置 leader 键（必须在所有插件与快捷键之前）
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 加载基础配置（选项、快捷键、自动命令）
require("config.options")
require("config.keymaps")
require("config.autocmds")

-- 加载插件管理器（Lazy.nvim）
-- 插件管理器的安装与初始化逻辑已移至 lua/config/lazy.lua
require("config.lazy")