return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")
      local js_debug = vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js"

      dap.adapters["pwa-node"] = {
        type = "server",
        host = "localhost",
        port = "${port}",
        executable = {
          command = "node",
          args = { js_debug, "${port}" },
        },
      }

      dap.adapters["node"] = dap.adapters["pwa-node"]
    end,
  },
  {
    "rcarriga/nvim-dap-ui",
    optional = true,
  },
}
