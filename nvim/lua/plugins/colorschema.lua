return {
  { "projekt0n/github-nvim-theme", name = "github-theme" },
  { "ellisonleao/gruvbox.nvim" },
  { "shaunsingh/nord.nvim" },
  { "nickkadutskyi/jb.nvim" },
  { "rose-pine/neovim" },
  { "Mofiqul/vscode.nvim" },
  { "smit4k/shale.nvim" },
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, -- ensure it loads first
    config = function()
      require("catppuccin").setup({
        transparent_background = true,
      })
    end,
  },
  {
    "sainnhe/sonokai",
    name = "sonokai",
    priority = 1000,
    config = function()
      -- enable transparency
      vim.g.sonokai_transparent_background = "1"

      -- optional: better contrast / style
      vim.g.sonokai_style = "default" -- or 'andromeda', 'atlantis', etc.
    end,
  },
  {
    "Yazeed1s/minimal.nvim",
    priority = 1000,
    config = function()
      -- enable transparency
      vim.g.minimal_transparent_background = true

      -- optional tweaks
      vim.g.minimal_italic_comments = false
      vim.g.minimal_italic_functions = true
    end,
  },

  -- Configure LazyVim to load which theme
  {
    "LazyVim/LazyVim",
    opts = {
      -- colorscheme = "vscode",
      -- colorscheme = "rose-pine",
      -- colorscheme = "jb",
      colorscheme = "github_dark",
      -- colorscheme = "tokyonight-night",
      -- colorscheme = "catppuccin-mocha",
      -- colorscheme = "sonokai",
      -- colorscheme = "minimal",
    },
  },
}
