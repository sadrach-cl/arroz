vim.o.updatetime = 5000

vim.api.nvim_create_autocmd("CursorHoldI", {
  pattern = "*",
  callback = function()
    if vim.bo.modified and vim.bo.buftype == "" then
      pcall(vim.cmd, "silent! w")
    end
    vim.cmd "stopinsert"
  end,
})
