-- 功能：编辑器主题、颜色高亮
-- 插件：folke/tokyonight.nvim
return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "storm",
        transparent = false,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          sidebars = "dark",
          floats = "dark",
        },
        on_colors = function(colors)
          colors.keyword      = "#FF5FFF"
          colors.func         = "#009EFF"
          colors.string       = "#3CCC3C"
          colors.number       = "#FF3C3C"
          colors.boolean      = "#FF9C3C"
          colors.comment      = "#7A7A7A"
          colors.variable     = "#E4E400"
          colors.type         = "#4FC1FF"
          colors.constant     = "#FF006C"
          colors.operator     = "#00E0E0"
          colors.property     = "#C06CFF"
          colors.parameter    = "#FF70A6"
        end,
        on_highlights = function(hl, c)
          hl.Keyword          = { fg = c.keyword, bold = true }
          hl.Function         = { fg = c.func }
          hl.String           = { fg = c.string }
          hl.Number           = { fg = c.number }
          hl.Boolean          = { fg = c.boolean }
          hl.Comment          = { fg = c.comment, italic = true }
          hl.Identifier       = { fg = c.variable }
          hl.Type             = { fg = c.type }
          hl.Constant         = { fg = c.constant }
          hl.Operator         = { fg = c.operator }
          hl.Property         = { fg = c.property }
          hl.Parameter        = { fg = c.parameter }

          hl["@keyword"]      = { link = "Keyword" }
          hl["@function"]     = { link = "Function" }
          hl["@string"]       = { link = "String" }
          hl["@number"]       = { link = "Number" }
          hl["@boolean"]      = { link = "Boolean" }
          hl["@comment"]      = { link = "Comment" }
          hl["@variable"]     = { link = "Identifier" }
          hl["@type"]         = { link = "Type" }
          hl["@constant"]     = { link = "Constant" }
          hl["@operator"]     = { link = "Operator" }
          hl["@property"]     = { link = "Property" }
          hl["@parameter"]    = { link = "Parameter" }
        end,
      })
      vim.cmd.colorscheme("tokyonight")
    end
  }
}