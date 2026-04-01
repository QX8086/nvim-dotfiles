-- 功能：代码语法解析、高亮、缩进
-- 插件：nvim-treesitter
return {
  {
    "nvim-treesitter/nvim-treesitter",
    event = "BufReadPre",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true },
        sync_install = false,
        auto_install = true,
        ensure_installed = {
          "c", "cpp", "python", "javascript", "typescript",
          "html", "css", "lua", "json", "yaml"
        },
      })
    end
  }
}