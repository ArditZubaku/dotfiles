-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Buffer navigation with Tab / Shift-Tab
vim.keymap.set("n", "<Tab>", function()
  vim.cmd("bnext")
end, { desc = "Next buffer" })

vim.keymap.set("n", "<S-Tab>", function()
  vim.cmd("bprevious")
end, { desc = "Previous buffer" })

vim.keymap.set("n", "<leader>sr", function()
  -- Get the full path of the current file
  local current_file_path = vim.fn.expand("%:p")

  -- Open grug-far and pre-fill the 'paths' field
  require("grug-far").open({
    prefills = {
      paths = current_file_path,
    },
  })
end, { desc = "[S]earch [F]ile (grug-far)" })

-- Split windows easily
-- vim.keymap.set("n", "<leader>sv", "<cmd>split<cr>", { desc = "Split Horizontally" })
-- vim.keymap.set("n", "<leader>sh", "<cmd>vsplit<cr>", { desc = "Split Vertically" })

-- Window splits (horizontal & vertical)
vim.keymap.set("n", "<leader>sv", function()
  vim.cmd("split") -- horizontal split (new window below)
end, { desc = "Split Window Horizontally" })

vim.keymap.set("n", "<leader>sh", function()
  vim.cmd("vsplit") -- vertical split (new window right)
end, { desc = "Split Window Vertically" })
--
-- local function tmux(cmd)
--   if not vim.env.TMUX then
--     vim.notify("Not inside tmux", vim.log.levels.WARN)
--     return
--   end
--
--   vim.fn.system({ "tmux", unpack(vim.split(cmd, " ")) })
-- end
--
-- -- Split tmux panes
-- vim.keymap.set("n", "<leader>th", function()
--   tmux("split-window -h")
-- end, { desc = "tmux split horizontal" })
--
-- vim.keymap.set("n", "<leader>tv", function()
--   tmux("split-window -v")
-- end, { desc = "tmux split vertical" })
--
-- -- New tmux window (tab)
-- vim.keymap.set("n", "<leader>tn", function()
--   tmux("new-window")
-- end, { desc = "tmux new window" })
--
-- -- Close pane
-- vim.keymap.set("n", "<leader>tq", function()
--   tmux("kill-pane")
-- end, { desc = "tmux close pane" })

-- Remove LazyVim window navigation
vim.keymap.del("n", "<C-h>")
vim.keymap.del("n", "<C-j>")
vim.keymap.del("n", "<C-k>")
vim.keymap.del("n", "<C-l>")

-- Rebind to tmux navigator
vim.keymap.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<cr>", { silent = true })
vim.keymap.set("n", "<C-j>", "<cmd>TmuxNavigateDown<cr>", { silent = true })
vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<cr>", { silent = true })
vim.keymap.set("n", "<C-l>", "<cmd>TmuxNavigateRight<cr>", { silent = true })
