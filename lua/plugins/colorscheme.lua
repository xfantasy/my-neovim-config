return {
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    cond = vim.g.neovide ~= nil,
    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = true,
      })
      vim.o.background = "dark"
      vim.g.neovide_opacity = 0.85
      vim.g.neovide_window_blurred = true
      vim.cmd.colorscheme("tokyonight-night")
    end,
  }
}
