-- Extends LazyVim's dap extra with xcodebuild.nvim integration
-- Enable the dap extra first: :LazyExtras -> select lazyvim.plugins.extras.dap.core
return {
  {
    "mfussenegger/nvim-dap",
    optional = true,
    dependencies = {
      "wojciech-kulik/xcodebuild.nvim",
    },
    config = function()
      local dap = require("dap")
      local xcodebuild = require("xcodebuild.integrations.dap")

      -- Codelldb adapter for iOS/macOS debugging
      dap.adapters.codelldb = {
        type = "server",
        port = "13000",
        executable = {
          command = vim.fn.expand("~/.local/share/nvim/codelldb/extension/adapter/codelldb"),
          args = {
            "--port",
            "13000",
            "--liblldb",
            "/Applications/Xcode.app/Contents/SharedFrameworks/LLDB.framework/Versions/A/LLDB",
          },
        },
      }

      dap.configurations.swift = {
        {
          name = "iOS App Debugger",
          type = "codelldb",
          request = "attach",
          pid = xcodebuild.wait_for_pid,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
        },
      }

      -- Xcodebuild debug keymaps
      vim.keymap.set("n", "<leader>dd", xcodebuild.build_and_debug, { desc = "Build & Debug" })
      vim.keymap.set("n", "<leader>dr", xcodebuild.debug_without_build, { desc = "Debug Without Build" })
      vim.keymap.set("n", "<leader>dt", xcodebuild.debug_tests, { desc = "Debug Tests" })
      vim.keymap.set("n", "<leader>dT", xcodebuild.debug_class_tests, { desc = "Debug Class Tests" })
    end,
  },
}
