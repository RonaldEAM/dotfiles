return {
  {
    "APZelos/blamer.nvim",
    init = function()
      vim.g.blamer_show_in_insert_modes = 0
    end,
    cmd = "BlamerToggle"
  }
}
