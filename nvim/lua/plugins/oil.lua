return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons", "echasnovski/mini.nvim" }, -- <- add this for icons
  config = function()
    require("oil").setup({
      columns = { "icon" },
    })
  end,
}
