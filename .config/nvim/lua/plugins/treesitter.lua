return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "markdown",
        "markdown_inline",
        "bash",
        "css",
        "html",
        "javascript",
        "json",
        "lua",
        "python",
        "toml",
        "tsx",
        "typescript",
        "yaml",
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
