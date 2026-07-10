return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = function()
      return {
        transparent = true, -- Matches Neovim background to Kitty background
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
        on_colors = function(colors)
          -- Inject Matugen Material You Colors Dynamically
          colors.bg = "#19120d"
          colors.fg = "#f0dfd8"
          colors.bg_dark = "#54433a"
          colors.bg_float = "#19120d"
          colors.bg_highlight = "#3c332e"
          colors.bg_popup = "#261e19"
          colors.bg_search = "#c9cd5e"
          colors.bg_sidebar = "#221a15"
          colors.bg_statusline = "#261e19"
          colors.bg_visual = "#54433a"
          colors.border = "#a28c81"
          colors.fg_dark = "#dac2b5"
          colors.fg_float = "#f0dfd8"
          colors.fg_gutter = "#54433a"
          colors.fg_sidebar = "#dac2b5"
          colors.blue = "#ffb68c"
          colors.blue0 = "#ac5b24"
          colors.blue1 = "#ffb68c"
          colors.blue2 = "#ffb68c"
          colors.blue5 = "#ffb68c"
          colors.blue6 = "#ffb68c"
          colors.blue7 = "#ffb68c"
          colors.cyan = "#f1bb9d"
          colors.dark3 = "#54433a"
          colors.dark5 = "#54433a"
          colors.error = "#ffb4ab"
          colors.green = "#c9cd5e"
          colors.green1 = "#c9cd5e"
          colors.green2 = "#c9cd5e"
          colors.hint = "#f1bb9d"
          colors.info = "#ffb68c"
          colors.magenta = "#c9cd5e"
          colors.magenta2 = "#c9cd5e"
          colors.orange = "#ffb4ab"
          colors.purple = "#ffb68c"
          colors.red = "#ffb4ab"
          colors.red1 = "#ffb4ab"
          colors.teal = "#f1bb9d"
          colors.terminal_black = "#19120d"
          colors.warning = "#ffb4ab"
          colors.yellow = "#f1bb9d"
        end,
      }
    end,
  }
}
