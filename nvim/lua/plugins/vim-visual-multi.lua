return {
  {
    "mg979/vim-visual-multi",
    branch = "master",
    init = function()
      vim.g.VM_maps = {
        ["Select All"] = "<leader>A",
        ["Visual All"] = "<leader>A",
      }
      -- After selecting all, go back to first region (near original position)
      vim.g.VM_reselect_first = 1
    end,
  },
}
