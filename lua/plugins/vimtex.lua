return {
  "lervag/vimtex",
  lazy = false,
  config = function()
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_quickfix_method = "pplatex"
    vim.g.vimtex_mappings_disable = { ["n"] = { "K" } }
  end,
}
