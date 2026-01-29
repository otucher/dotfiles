return {
  {
    "AckslD/swenv.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("swenv").setup({
        get_venvs = function(venvs_path)
          local venvs = {}
          -- Check for .venv in current working directory
          local cwd_venv = vim.fn.getcwd() .. "/.venv"
          if vim.fn.isdirectory(cwd_venv) == 1 then
            table.insert(venvs, {
              name = ".venv (project)",
              path = cwd_venv,
              source = "cwd",
            })
          end
          -- Also get venvs from default locations
          for _, venv in ipairs(require("swenv.api").get_venvs(venvs_path)) do
            table.insert(venvs, venv)
          end
          return venvs
        end,
        post_set_venv = function()
          vim.cmd("LspRestart")
        end,
      })
    end,
    keys = {
      { "<leader>cv", function() require("swenv.api").pick_venv() end, desc = "Select VirtualEnv" },
    },
  },
}
