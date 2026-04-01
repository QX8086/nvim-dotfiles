-- 功能：搜索、语言专用工具、杂项增强
-- 插件：
-- telescope          模糊搜索
-- venv-selector      Python虚拟环境切换
-- clangd_extensions  C/C++增强
-- nvim-lint          代码检查（ESLint）
-- conform.nvim       代码格式化（Prettier）
return {
  -- 模糊搜索
  {
    "nvim-telescope/telescope.nvim",
    keys = { { "<leader>f", desc = "Telescope prefix" } },
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          mappings = {
            i = {
              ["<C-j>"] = "move_selection_next",
              ["<C-k>"] = "move_selection_previous",
            },
          },
        },
      })
      telescope.load_extension("fzf")
      local map = vim.keymap.set
      map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
      map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
      map("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "Find buffers" })
      map("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "Help tags" })
      map("n", "<leader>fk", "<cmd>Telescope keymaps<CR>", { desc = "Keymaps" })
    end
  },

  -- Python 虚拟环境
  {
    "linux-cultist/venv-selector.nvim",
    ft = "python",
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
      require("venv-selector").setup()
      vim.keymap.set("n", "<leader>pv", ":VenvSelect<CR>", { desc = "Select Python venv" })
    end
  },

  -- C/C++ LSP 增强
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp", "objc", "objcpp" },
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
      require("clangd_extensions").setup()
    end
  },

  -- ==============================
  -- 代码检查：nvim-lint（分体式 · 已修复 Windows）
  -- ==============================
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require("lint")

      -- Windows 适配：指定 eslint.cmd 而不是 eslint
      lint.linters.eslint.cmd = "eslint.cmd"

      -- 强制读取你的全局配置（确保一定生效）
      lint.linters.eslint.args = {
        "--config",
        "C:/Users/X220/AppData/Local/nvim/eslint.config.js",	-- 这是eslint.config.js的地址
      }

      lint.linters_by_ft = {
        javascript = { "eslint" },
        typescript = { "eslint" },
        javascriptreact = { "eslint" },
        typescriptreact = { "eslint" },
        vue = { "eslint" },
      }

      vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        callback = function()
          lint.try_lint()
        end,
      })
    end
  },

  -- ==============================
  -- 代码格式化：conform.nvim（分体式）
  -- ==============================
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local conform = require("conform")
      conform.setup({
        formatters_by_ft = {
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          vue = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          json = { "prettier" },
        },
        format_on_save = {
          lsp_fallback = true,
          async = false,
          timeout_ms = 500,
        },
      })
    end
  },
}