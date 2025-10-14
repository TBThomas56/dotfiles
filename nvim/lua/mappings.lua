require("nvchad.mappings")

-- add yours here

local map = vim.keymap.set
local nomap = vim.keymap.del

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
-- Plugin Manager Mappings
map("n", "<leader>ll", "<cmd> Lazy <cr>", { desc = "Lazy Package Manager" })
map("n", "<leader>ls", "<cmd> Lazy sync <cr>", { desc = "Lazy Sync" })
map("n", "<leader>mia", "<cmd> MasonInstallAll <cr>", { desc = "Mason Install" })
map("n", "<leader>mm", "<cmd> Mason <cr>", { desc = "Mason" })
-- Overall Motions and Saves
map("n", "<leader>sv", "<cmd> vsp <cr>")
map("n", "<leader>ss", "<cmd> sp <cr>")
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<leader>dw", "<cmd> q <cr>")
map("n", "<leader>dd", "<cmd> qa <cr>")
map("n", "<leader>E", "<cmd> NvimTreeToggle <cr>")
nomap("n", "<C-n>")
map("n", "<leader>rr", "<cmd>set nu!<CR>", { desc = "toggle line number" })
nomap("n", "<leader>n")
-- Resize Windows
map("n", "<C-S-Down>", ":resize +2<CR>", { desc = "Resize Horizontal Split Down" })
map("n", "<C-S-Up>", ":resize -2<CR>", { desc = "Resize Horizontal Split Up" })
map("n", "<C-S-Left>", ":vertical resize -2<CR>", { desc = "Resize Vertical Split Down" })
map("n", "<C-S-Right>", ":vertical resize +2<CR>", { desc = "Resize Vertical Split Up" })
-- telescope
map("n", "<leader> ", "<cmd>Telescope live_grep<CR>", { desc = "telescope live grep" })
nomap("n", "<leader>fw")
--DAP
map("n", "<Leader>dl", "<cmd>lua require'dap'.step_into()<CR>", { desc = "Debugger step into" })
map("n", "<Leader>dj", "<cmd>lua require'dap'.step_over()<CR>", { desc = "Debugger step over" })
map("n", "<Leader>dk", "<cmd>lua require'dap'.step_out()<CR>", { desc = "Debugger step out" })
map("n", "<Leader>dc", "<cmd>lua require'dap'.continue()<CR>", { desc = "Debugger continue" })
map("n", "<Leader>db", "<cmd>lua require'dap'.toggle_breakpoint()<CR>", { desc = "Debugger toggle breakpoint" })
map(
	"n",
	"<Leader>dC",
	"<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<CR>",
	{ desc = "Debugger set conditional breakpoint" }
)
map("n", "<Leader>de", "<cmd>lua require'dap'.terminate()<CR>", { desc = "Debugger reset" })
map("n", "<Leader>dr", "<cmd>lua require'dap'.run_last()<CR>", { desc = "Debugger run last" })

-- rustaceanvim
map("n", "<Leader>dt", "<cmd>lua vim.cmd('RustLsp testables')<CR>", { desc = "Debugger testables" })
