return {
  {
    "tpope/vim-fugitive",
    keys = {
      { "<leader>gs", ":G<CR>" },
      { "<leader>gl", ":0Gclog<CR>" },
      { "<leader>ge", ":Gedit<CR>" },
    }
  },
  -- {
  --   "NeogitOrg/neogit",
  --   dependencies = {
  --     "nvim-lua/plenary.nvim",         -- required
  --     "sindrets/diffview.nvim",        -- optional - Diff integration
  --
  --     -- Only one of these is needed.
  --     "nvim-telescope/telescope.nvim", -- optional
  --     -- "ibhagwan/fzf-lua",              -- optional
  --     -- "echasnovski/mini.pick",         -- optional
  --   },
  --   config = true,
  --   keys = {
  --     { "<leader>gs", function() require("neogit").open({ kind = "floating" }) end, desc = "[G]it [S]tatus" },
  --   }
  -- }
}
