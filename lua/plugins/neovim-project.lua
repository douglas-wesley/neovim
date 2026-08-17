return {
  {
    "coffebar/neovim-project",
    opts = {
      projects = { "~/Dev/*/*" },
      ignore_projects = {},
      last_session_on_startup = false,
      per_branch_sessions = false,
      follow_symlinks = "none",
      picker = {
        type = "telescope",
      },
    },
    init = function()
      vim.opt.sessionoptions:append("globals")
    end,
    keys = {
      { "<leader>fp", "<cmd>NeovimProjectHistory<CR>", desc = "Projects" },
      { "<leader>fP", "<cmd>NeovimProjectDiscover<CR>", desc = "Discover Projects" },
    },
    dependencies = {
      { "nvim-lua/plenary.nvim" },
      { "Shatur/neovim-session-manager" },
      { "nvim-telescope/telescope.nvim" },
    },
    lazy = false,
    priority = 100,
  },
}
