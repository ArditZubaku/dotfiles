return {
  {
    "christoomey/vim-tmux-navigator",
    lazy = false,
    init = function()
      -- VERY IMPORTANT: disable default mappings
      vim.g.tmux_navigator_no_mappings = 1
    end,
    config = function()
      local opts = { silent = true, noremap = true }

      vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<cr>", opts)
      vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<cr>", opts)
      vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<cr>", opts)
      vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<cr>", opts)
    end,
  },
}
