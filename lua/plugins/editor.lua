return {
  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "lua", "vim", "vimdoc", "query",
          "javascript", "typescript", "tsx",
          "html", "css", "json", "yaml",
          "python", "bash", "markdown", "markdown_inline",
        },
      })
    end,
  },

  -- 自动括号配对
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = true,
  },

  -- 注释 gcc / gc
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    config = true,
  },
}
