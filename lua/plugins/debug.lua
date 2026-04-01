-- 功能：代码调试（多语言支持）
-- 插件：
-- nvim-dap           调试核心
-- nvim-dap-ui        调试界面
-- mason-nvim-dap     自动安装调试器
-- dap-python/python 调试
-- dap-go/go 调试
-- one-small-step-for-vimkind/lua调试
return {
  {
    "mfussenegger/nvim-dap",
    keys = { { "<leader>d", desc = "Debug" } },
    cmd = {
      "DapContinue", "DapToggleBreakpoint", "DapStepOver",
      "DapStepInto", "DapStepOut", "DapTerminate", "DapUiToggle",
    },
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "jay-babu/mason-nvim-dap.nvim",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
      dapui.setup()
      require("mason-nvim-dap").setup({
        automatic_installation = true,
        ensure_installed = { "cppdbg", "python", "go", "lua" },
      })
    end,
  },
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = "mfussenegger/nvim-dap",
    config = function() require("dap-python").setup("python") end,
  },
  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = "mfussenegger/nvim-dap",
    config = function() require("dap-go").setup() end,
  },
  {
    "jbyuki/one-small-step-for-vimkind",
    ft = "lua",
    dependencies = "mfussenegger/nvim-dap",
    config = function() require("nvim-lua-plugin.debug") end,
  },
  {
    "jay-babu/mason-nvim-dap.nvim",
    ft = { "c", "cpp" },
    dependencies = { "mfussenegger/nvim-dap", "williamboman/mason.nvim" },
  },
}