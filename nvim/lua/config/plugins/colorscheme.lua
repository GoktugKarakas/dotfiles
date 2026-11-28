return {
  "catppuccin/nvim",
  name = "catppuccin",
  priority = 1000,
  opts = {
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    background = {
      light = "latte",
      dark = "mocha",
    },
    transparent_background = false, -- set true if your terminal emulator has blur/transparency
    term_colors = true,             -- set terminal colors inside neovim terminal
    dim_inactive = {
      enabled = true,               -- visually dims splits you are not actively focused on
      shade = "dark",
      percentage = 0.15,
    },
    styles = {
      comments = { "italic" },
      conditionals = { "italic" },
      loops = {},
      functions = { "bold" },
      keywords = {},
      strings = {},
      variables = {},
      numbers = {},
      booleans = { "bold" },
      properties = {},
      types = { "bold" },
      operators = {},
    },
    color_overrides = {
      mocha = {
        -- Darken the base canvas slightly if you prefer higher contrast
       base = "#181825", 
       mantle = "#11111b",
       crust = "#0c0c12",
      },
    },
    custom_highlights = function(colors)
      return {
        -- Give line numbers crisp contrast
        LineNr = { fg = colors.surface1 },
        CursorLineNr = { fg = colors.mauve, bold = true },

        -- Subtle, non-intrusive cursorline and visual selection
        CursorLine = { bg = colors.surface0 },
        Visual = { bg = colors.surface1, style = { "bold" } },

        -- Clean floating window borders (LSP popups, Telescope, etc.)
        FloatBorder = { fg = colors.mauve, bg = colors.mantle },
        NormalFloat = { bg = colors.mantle },

        -- Clean vertical split separator bar
        WinSeparator = { fg = colors.surface0, bold = false },
      }
    end,
    integrations = {
      cmp = true,
      gitsigns = true,
      nvimtree = true,
      treesitter = true,
      notify = false,
      mini = {
        enabled = true,
        indentscope_color = "",
      },
      native_lsp = {
        enabled = true,
        virtual_text = {
          errors = { "italic" },
          hints = { "italic" },
          warnings = { "italic" },
          information = { "italic" },
        },
        underlines = {
          errors = { "underline" },
          hints = { "underline" },
          warnings = { "underline" },
          information = { "underline" },
        },
      },
    },
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin")
  end,
}
