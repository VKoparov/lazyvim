-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("TerminalStatusline", { clear = true }),
  desc = "Use the regular statusline background in terminal windows",
  callback = vim.schedule_wrap(function(event)
    for _, win in ipairs(vim.fn.win_findbuf(event.buf)) do
      local highlights = vim.split(vim.wo[win].winhighlight, ",", { trimempty = true })
      local filtered = vim.tbl_filter(function(highlight)
        return highlight ~= "StatusLine:StatusLineTerm" and highlight ~= "StatusLineNC:StatusLineTermNC"
      end, highlights)
      if #filtered ~= #highlights then
        vim.wo[win].winhighlight = table.concat(filtered, ",")
      end
    end
  end),
})
