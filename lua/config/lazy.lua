-- lua/config/lazy.lua
-- 功能：Lazy.nvim 插件管理器的自动安装与初始化
-- 官方推荐：将插件管理器单独模块化，便于维护

-- 定义 Lazy.nvim 的安装路径
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- 如果 Lazy.nvim 未安装，则自动从 GitHub 克隆最新稳定版
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- 使用最新稳定版，确保兼容性
    lazypath,
  })
end

-- 将 Lazy.nvim 加入 Neovim 运行时路径，使其生效
vim.opt.rtp:prepend(lazypath)

-- 加载并初始化 Lazy.nvim
-- 自动加载 lua/plugins/ 目录下所有插件配置
require("lazy").setup("plugins", {
  -- 检查插件更新（后台静默检查，不弹出通知）
  checker = {
    enabled = true,
    notify = false,
  },
  -- 自动检测配置文件变更并重载（静默不通知）
  change_detection = {
    notify = false,
  },
})