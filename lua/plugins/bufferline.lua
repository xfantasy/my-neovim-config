return {
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup({
        options = {
          mode = "buffers",
          diagnostics = "nvim_lsp",
          close_command = function(bufnr)
            if bufnr == vim.api.nvim_get_current_buf() then
              vim.cmd("bprevious")
            end
            vim.cmd("bdelete " .. bufnr)
          end,
          offsets = {
            { filetype = "neo-tree", text = "File Explorer", text_align = "center" },
          },
          show_close_icon = false,
          separator_style = "thin",
        },
      })
    end,
  },
}
