local copilot_opts = {
	window = {
		border = "rounded",
		layout = "vertical",
		vertical = 1,
		horizontal = 0.3,
	},
	auto_insert_mode = true,
}

return {
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = {
			{ "zbirenbaum/copilot.lua" }, -- or zbirenbaum/copilot.lua
			{ "nvim-lua/plenary.nvim", branch = "master" }, -- for curl, log and async functions
		},
		build = "make tiktoken", -- Only on MacOS or Linux
		opts = copilot_opts, -- <c-l>: resets the chat window
		-- q: quits chat bar
		keys = {
			{ "<leader>zc", "<cmd>CopilotChatToggle<cr>", desc = "Copilot Chat" },
			{ "<leader>zm", "<cmd>CopilotChatModels<cr>", desc = "Choose Copilot Model" },
		},
		-- See Commands section for default commands if you want to lazy load on them
	},
}
