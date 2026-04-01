-- 功能：界面美化与基础交互组件
-- 插件：
-- nvim-tree        文件树
-- lualine          状态栏
-- bufferline       标签栏
-- toggleterm       悬浮终端
-- alpha-nvim       启动界面
-- nvim-web-devicons 图标支持
return {
  -- 文件树
  {
    "nvim-tree/nvim-tree.lua",
    keys = { { "<leader>e", desc = "Toggle file tree" } },
    cmd = "NvimTreeToggle",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup({
        sort_by = "case_sensitive",
        view = { width = 30, side = "left" },
        renderer = { group_empty = true },
        filters = { dotfiles = false },
      })
      vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle file tree" })
    end,
  },

  -- 状态栏
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "tokyonight",
          section_separators = "",
          component_separators = "",
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { "filename" },
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },

  -- 标签栏
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          numbers = "none",
          close_command = "bdelete! %d",
          right_mouse_command = "bdelete! %d",
          diagnostics = "nvim_lsp",
          separator_style = "slant",
        }
      })
      vim.keymap.set("n", "<S-l>", ":BufferLineCycleNext<CR>", { desc = "Next buffer" })
      vim.keymap.set("n", "<S-h>", ":BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
      vim.keymap.set("n", "<leader>bd", ":bdelete<CR>", { desc = "Close buffer" })
    end,
  },

  -- 终端
  {
    "akinsho/toggleterm.nvim",
    keys = { { "<leader>tt", desc = "Toggle terminal" } },
    config = function()
      require("toggleterm").setup({
        size = 10,
        open_mapping = [[<leader>tt]],
        shade_terminals = true,
        start_in_insert = true,
        persist_size = true,
        direction = "float",
      })
    end,
  },

  -- 启动界面
  {
    "goolord/alpha-nvim",
    lazy = false,
    priority = 150,
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")
      dashboard.section.header.val = {
        "   ⣴⣶⣤⡤⠦⣤⣀⣤⠆     ⣈⣉⣉⣉⣓⣶⣄ ",
        "    ⠉⠹⣾⣙⠛⠉⠉⠉⠉⠉⠛⢻⣏⠁    ⠻⡿⠛⠛⠛⠛⠻⣆ ",
        "   ⠤⠤⠤⣬⣙⣛⣛⣛⣛⣛⣛⣉⣤⠤⠤    ⣤⣤ ",
        "   ⠀⠀⠀⣿⡿⠿⠿⠿⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿ ",
        "   ⠀⠀⠀⠛⠁⠀⠀⠀⠀⠈⠛⢿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿ ",
        "   ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠻⢿⣿⣿⣿⣿⣿⣿⣿⣿ ",
        "   ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠙⠛⠛⠛⠛⠛⠛ ",
      }
      dashboard.section.buttons.val = {
        dashboard.button("e", "  New file", ":ene <BAR> startinsert<CR>"),
        dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("t", "  Find text", ":Telescope live_grep<CR>"),
        dashboard.button("c", "  Config", ":e $MYVIMRC<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }
      alpha.setup(dashboard.opts)
    end,
  },
}