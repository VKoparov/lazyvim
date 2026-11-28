local function pill(component, color)
  return {
    component,
    color = color,
    padding = 1,
    separator = { left = "", right = "" },
  }
end

local function gap()
  return {
    function()
      return " "
    end,
    color = "lualine_c_normal",
    padding = 0,
  }
end

return {
  "nvim-lualine/lualine.nvim",
  opts = function()
    return {
      options = {
        component_separators = "",
        section_separators = "",
      },
      sections = {
        lualine_a = { pill("mode") },
        lualine_c = { gap(), pill("filename", "CursorLine") },
        lualine_x = { "encoding", "fileformat", pill("filetype", "CursorLine") },
        lualine_y = { gap(), pill("progress") },
        lualine_z = { gap(), pill("location") },
      },
    }
  end,
}
