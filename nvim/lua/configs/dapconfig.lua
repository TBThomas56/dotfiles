require("dap").adapters.go = {
	type = "executable",
	command = "dlv",
	args = { "dap" },
}

require("dap").configurations.go = {
	{
		type = "go",
		name = "Debug",
		request = "launch",
		program = "${file}",
	},
}

-- need to modify this to your device location of python
local python_path = vim.env.HOME .. "/python-dap-venv/bin/python"
require("dap").adapters.python = {
	type = "executable",
	command = python_path,
	args = { "-m", "debugpy.adapter" },
}

require("dap").configurations.python = {
	{
		type = "python",
		request = "launch",
		name = "Launch file",
		program = "${file}",
		pythonPath = function()
			return python_path
		end,
	},
}
