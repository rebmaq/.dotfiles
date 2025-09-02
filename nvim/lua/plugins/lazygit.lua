-- nvim v0.8.0
-- return {
--     "kdheepak/lazygit.nvim",
--     lazy = true,
--     cmd = {
--         "LazyGit",
--         "LazyGitConfig",
--         "LazyGitCurrentFile",
--         "LazyGitFilter",
--         "LazyGitFilterCurrentFile",
--     },
--     -- optional for floating window border decoration
--     dependencies = {
--         "nvim-lua/plenary.nvim",
--     },
--     -- setting the keybinding for LazyGit with 'keys' is recommended in
--     -- order to load the plugin when the command is run for the first time
--     keys = {
--         { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
--     }
-- }


return {
  "kdheepak/lazygit.nvim",
  cmd = { "LazyGit", "LazyGitConfig", "LazyGitCurrentFile", "LazyGitFilter" },
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    { "<leader>lg", "<cmd>LazyGit<cr>", desc = "Open LazyGit" },
  },
  config = function()
    -- Use plenary for reliable floating windows
    vim.g.lazygit_floating_window_use_plenary = 1
    vim.g.lazygit_floating_window_scaling_factor = 0.9
    vim.g.lazygit_floating_window_winblend = 0
    vim.g.lazygit_floating_window_border_chars =
      { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }

    -- Always open in git root
    vim.g.lazygit_use_neovim_remote = 1
  end,
}
