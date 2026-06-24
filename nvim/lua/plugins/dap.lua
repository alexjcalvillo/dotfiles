local dap = require('dap')
local dapui = require('dapui')

dapui.setup()

dap.listeners.after.event_initialized['dapui_config'] = function()
  dapui.open()
end
dap.listeners.before.event_terminated['dapui_config'] = function()
  dapui.close()
end
dap.listeners.before.event_exited['dapui_config'] = function()
  dapui.close()
end

-- 1. Configure the Node.js adapter (v8-inspector)
dap.adapters.node2 = {
  type = 'executable',
  command = 'node',
  args = { os.getenv('HOME') .. '/.config/nvim/debug-adapters/vscode-node-debug2/out/src/nodeDebug.js' },
}

-- Alternative: pwa-node (preferred for modern Node)
dap.adapters['pwa-node'] = {
  type = 'server',
  host = 'localhost',
  port = '${port}',
  executable = {
    command = 'node',
    args = { os.getenv('HOME') .. '/.config/nvim/debug-adapters/js-debug/src/dapDebugServer.js', '${port}' },
  }
}

-- 2. Configuration for specific languages
for _, language in ipairs({ "typescript", "javascript", "typescriptreact" }) do
  dap.configurations[language] = {
    {
      type = 'pwa-node',
      request = 'attach',
      name = 'Attach to Port 9229',
      address = 'localhost',
      port = 9229,
      cwd = vim.fn.getcwd(),
    },
  }
end

-- Python adapter + configurations via dap-python
local dap_python = require('dap-python')
dap_python.setup('uv')

-- Add a venv-aware launch config that uses the project's .venv
table.insert(dap.configurations.python, 1, {
  type = 'python',
  request = 'launch',
  name = 'Launch current file (venv)',
  program = '${file}',
  cwd = vim.fn.getcwd(),
  pythonPath = function()
    local venv = vim.fn.getcwd() .. '/.venv/bin/python'
    if vim.fn.executable(venv) == 1 then
      return venv
    end
    return 'python3'
  end,
})

-- 3. Keymaps
vim.keymap.set('n', '<F5>', function() require('dap').continue() end, { desc = 'DAP: Continue' })
vim.keymap.set('n', '<F10>', function() require('dap').step_over() end, { desc = 'DAP: Step Over' })
vim.keymap.set('n', '<F11>', function() require('dap').step_into() end, { desc = 'DAP: Step Into' })
vim.keymap.set('n', '<F12>', function() require('dap').step_out() end, { desc = 'DAP: Step Out' })
vim.keymap.set('n', '<leader>b', function() require('dap').toggle_breakpoint() end, { desc = 'DAP: Toggle Breakpoint' })
vim.keymap.set('n', '<leader>dr', function() require('dap').repl.open() end, { desc = 'DAP: Open REPL' })
vim.keymap.set('n', '<leader>du', function() require('dapui').toggle() end, { desc = 'DAP: Toggle UI' })
