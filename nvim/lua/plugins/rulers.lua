return {
  "lukas-reineke/virt-column.nvim",
  opts = {
    char = "▏", -- thinner line than │
    virtcolumn = "80,100,120",
    highlight = { "Ruler80", "Ruler100", "Ruler120" },
  },
  init = function()
    vim.api.nvim_set_hl(0, "Ruler80", { fg = "#2f4f2f" }) -- dim green
    vim.api.nvim_set_hl(0, "Ruler100", { fg = "#6b6130" }) -- dim gold
    vim.api.nvim_set_hl(0, "Ruler120", { fg = "#6b3a3a" }) -- dim coral
  end,
}
