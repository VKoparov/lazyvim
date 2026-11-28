local function pill(component, color)
  return {
    component,
    color = color,
    padding = 1,
    separator = { left = "", right = "" },
  }
end

local function gap(condition)
  return {
    function()
      return " "
    end,
    color = "lualine_c_normal",
    padding = 0,
    cond = condition,
  }
end

return {
  "nvim-lualine/lualine.nvim",
  opts = function()
    local git = { gap(), pill("branch") }
    local function add_diff_pill(kind, symbol, highlight)
      local function count()
        return (vim.b.gitsigns_status_dict or {})[kind] or 0
      end
      git[#git + 1] = gap(function()
        return count() > 0
      end)
      git[#git + 1] = pill(function()
        local value = count()
        return value > 0 and (symbol .. value) or ""
      end, function()
        local foreground = vim.api.nvim_get_hl(0, { name = highlight, link = false }).fg
        return { fg = foreground and ("#%06x"):format(foreground) or nil }
      end)
    end
    add_diff_pill("added", "+", "GitSignsAdd")
    add_diff_pill("changed", "~", "GitSignsChange")
    add_diff_pill("removed", "-", "GitSignsDelete")

    return {
      options = {
        component_separators = "",
        section_separators = "",
      },
      sections = {
        lualine_a = { pill("mode") },
        lualine_b = git,
        lualine_c = { "diagnostics", gap(), pill("filename", "CursorLine") },
        lualine_x = { "encoding", "fileformat", pill("filetype", "CursorLine") },
        lualine_y = { gap(), pill("progress") },
        lualine_z = { gap(), pill("location") },
      },
    }
  end,
}
