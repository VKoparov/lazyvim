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
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = { pill("mode") },
        lualine_b = {
          gap(),
          { "branch", separator = { left = "" } },
          "diff",
          "diagnostics",
          {
            function()
              local branch = require("lualine.components.branch.git_branch").get_branch()
              return branch ~= "" and " " or ""
            end,
            padding = 0,
          },
        },
        lualine_c = { gap(), pill("filename", "CursorLine") },
        lualine_x = { "encoding", "fileformat", pill("filetype", "CursorLine") },
        lualine_y = { gap(), pill("progress") },
        lualine_z = { gap(), pill("location") },
      },
    }
  end,
}
