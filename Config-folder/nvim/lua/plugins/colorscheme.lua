return {
  {
    "vague-theme/vague.nvim",
    lazy = false,
    priority = 1000,
    opts = { transparent = false },
    init = function()
      vim.cmd.colorscheme "vague"
    end,
  },

  -- leader + tt to toggle transparency
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    opts = {
      extra_groups = {
        "NvimTreeNormal",
        "NvimTreeNormalNC",
        "NvimTreeSignColumn",
        "NvimTreeEndOfBuffer",
        "NvimTreeWinSeparator",
      },
    },
  },
}
