return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons", -- optional, but recommended
    },
    lazy = false, -- neo-tree will lazily load itself
    keys = {
      { "<leader>e", "<cmd>Neotree reveal=true<CR>", desc = "Focus Explorer" },
      { "<leader>E", "<cmd>Neotree toggle<CR>", desc = "Toggle Explorer" },
      { "<C-S-b>", "<cmd>Neotree toggle<CR>", desc = "Toggle Explorer" },
    },
    init = function()
      vim.api.nvim_create_autocmd("DirChanged", {
        callback = function()
          if vim.bo.filetype ~= "neo-tree" or vim.v.event.scope ~= "tabpage" then
            return
          end

          local path = vim.v.event.cwd
          for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
            if vim.fn.haslocaldir(win, 0) == 1 then
              vim.api.nvim_win_call(win, function()
                vim.cmd.tcd(vim.fn.fnameescape(path))
              end)
            end
          end
        end,
      })
    end,
    opts = {
      close_if_last_window = true,
      window = {
        mappings = {
          ["l"] = { "open" },
          ["h"] = { "close_node" },
	  ["/"] = "none",
        },
      },
    },
  },
}
