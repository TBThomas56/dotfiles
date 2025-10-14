-- load defaults i.e lua_lsp
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require("nvchad.configs.lspconfig")

-- Default Servers
local servers = {
	"html",
	"cssls",
	"bashls",
	"clangd",
	"gopls",
	"helm_ls",
	"lua_ls",
	"marksman",
	"pyright",
	"ruff",
	"rust_analyzer",
	"ts_ls",
	"dockerls",
	"jsonls",
	"yamlls",
}

-- Configure servers with default config
for _, lsp in ipairs(servers) do
	vim.lsp.config[lsp] = {
		cmd = vim.lsp.config[lsp] and vim.lsp.config[lsp].cmd or nil,
		root_markers = vim.lsp.config[lsp] and vim.lsp.config[lsp].root_markers or nil,
		on_attach = nvlsp.on_attach,
		on_init = nvlsp.on_init,
		capabilities = nvlsp.capabilities,
	}
	vim.lsp.enable(lsp)
end

-- Custom configuration for helm_ls
vim.lsp.config.helm_ls = vim.tbl_deep_extend("force", vim.lsp.config.helm_ls or {}, {
	on_attach = nvlsp.on_attach,
	on_init = nvlsp.on_init,
	capabilities = nvlsp.capabilities,
	settings = {
		["helm-ls"] = {
			yamlls = {
				path = "yaml-language-server",
			},
		},
	},
})
vim.lsp.enable("helm_ls")
