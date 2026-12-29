return {
  { 
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
    },
  },
  { 
    "nvim-treesitter/nvim-treesitter", 
    branch = "main", 
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = { "lua", "nix", "python", "bash", "typescript", "tsx" },
        highlight = { enable = true },
      })
    end 
  },
}

