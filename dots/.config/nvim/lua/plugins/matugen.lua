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
          colors.bg = "#121318"
          colors.fg = "#e3e1e8"
          colors.bg_dark = "#454651"
          colors.bg_float = "#121318"
          colors.bg_highlight = "#34343a"
          colors.bg_popup = "#1f1f24"
          colors.bg_search = "#faadf1"
          colors.bg_sidebar = "#1b1b20"
          colors.bg_statusline = "#1f1f24"
          colors.bg_visual = "#454651"
          colors.border = "#8f909c"
          colors.fg_dark = "#c5c5d2"
          colors.fg_float = "#e3e1e8"
          colors.fg_gutter = "#454651"
          colors.fg_sidebar = "#c5c5d2"
          colors.blue = "#b8c4ff"
          colors.blue0 = "#4e5fa9"
          colors.blue1 = "#b8c4ff"
          colors.blue2 = "#b8c4ff"
          colors.blue5 = "#b8c4ff"
          colors.blue6 = "#b8c4ff"
          colors.blue7 = "#b8c4ff"
          colors.cyan = "#bfc5e8"
          colors.dark3 = "#454651"
          colors.dark5 = "#454651"
          colors.error = "#ffb4ab"
          colors.green = "#faadf1"
          colors.green1 = "#faadf1"
          colors.green2 = "#faadf1"
          colors.hint = "#bfc5e8"
          colors.info = "#b8c4ff"
          colors.magenta = "#faadf1"
          colors.magenta2 = "#faadf1"
          colors.orange = "#ffb4ab"
          colors.purple = "#b8c4ff"
          colors.red = "#ffb4ab"
          colors.red1 = "#ffb4ab"
          colors.teal = "#bfc5e8"
          colors.terminal_black = "#121318"
          colors.warning = "#ffb4ab"
          colors.yellow = "#bfc5e8"
        end,
      }
    end,
  }
}
