require("config.lazy")
require("config.windows-clipboard")
require("mason").setup()

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.g.netrw_dirhistmax = 0

vim.opt.number = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true

vim.keymap.set("n", "<leader>r", "ciw<C-r>0", opt)

vim.keymap.set("n", "<C-h>", "<C-w>h", opt)
vim.keymap.set("n", "<C-l>", "<C-w>l", opt)
vim.keymap.set("n", "gf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })
