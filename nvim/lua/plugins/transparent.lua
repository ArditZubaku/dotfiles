return {
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
          "NeoTreeEndOfBuffer",
          "NeoTreeWinSeparator",
        },
      })

      vim.cmd("TransparentEnable")

      -- reapply after colorscheme / UI reloads
      vim.api.nvim_create_autocmd("ColorScheme", {
        callback = function()
          vim.cmd("TransparentEnable")
        end,
      })
    end,
  },
}
