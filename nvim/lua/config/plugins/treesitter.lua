return {
  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
  {
    "nvim-treesitter/nvim-treesitter",
    event = { "BufReadPre", "BufNewFile" },
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")

      -- 1. Parser Installation Setup
      ts.setup({
        ensure_installed = {
          -- Core Neovim / Config
          "lua",
          "vim",
          "vimdoc",
          "query",

          -- Systems & Compiled Languages
          "c",
          "cpp",
          "c_sharp",
          "java",

          -- Web Development (Full-Stack & Frontend)
          "javascript",
          "typescript",
          "tsx", -- Replaced "jsx" with canonical "tsx"
          "html",
          "css",

          -- Scripting, Data & Databases
          "python",
          "sql",
          "bash",

          -- Markup, Documentation & Configs
          "markdown",
          "markdown_inline",
          "json",
          "yaml",
          "cmake",
          "gitignore",
          "dockerfile",
        },
      })

      -- 2. Native Highlighting & Indentation
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          -- Start syntax highlighting if a parser is available
          pcall(vim.treesitter.start, args.buf)
          -- Enable native treesitter indentation
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })

      -- 3. Incremental Selection Keymaps
      vim.keymap.set({ "n", "x" }, "<C-space>", function()
        require("nvim-treesitter.incremental_selection").init_selection()
      end, { desc = "Init/Increment Tree-sitter Selection" })

      vim.keymap.set("x", "<bs>", function()
        require("nvim-treesitter.incremental_selection").node_decremental()
      end, { desc = "Decrement Tree-sitter Selection" })
    end,
  },
}
