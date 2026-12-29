return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = { "rust_analyzer", "lua_ls", "wgsl_analyzer", "clangd", "bacon_ls", "nil_ls" },
				automatic_installation = true,
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "hrsh7th/cmp-nvim-lsp" },
		config = function()
			-- Inlay hints sur chaque buffer LSP
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(args)
					local client = vim.lsp.get_client_by_id(args.data.client_id)
					if client and client:supports_method("textDocument/inlayHint") then
						vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
					end
				end,
			})

			vim.lsp.config("rust_analyzer", {
				capabilities = capabilities,
				settings = {
					["rust-analyzer"] = {
						checkOnSave = false,
						check = {
							command = "clippy",
							extraArgs = { "--", "-W", "clippy::pedantic" },
						},
						cargo = { allFeatures = true },
						inlayHints = {
							typeHints = { enable = true },
							chainingHints = { enable = true },
							closureReturnTypeHints = { enable = "always" },
						},
					},
				},
			})
			vim.lsp.config("lua_ls", {
				capabilities = capabilities,
			})
			vim.lsp.config("bacon_ls", {
				capabilities = capabilities,
				init_options = {
					updateOnSave = true,
					updateOnSaveWaitMillis = 1000,
					updateOnChange = false,
				},
			})

			vim.lsp.config("zls", {
				capabilities = capabilities,
				settings = {
					zls = {
						enable_autofix = true,
						enable_snippets = true,
						enable_build_on_save = false,
						warn_style = true,
					},
				},
			})

			vim.lsp.enable("nil_ls")

			vim.lsp.config("wgsl_analyzer", {
				capabilities = capabilities,
			})
			vim.lsp.enable("rust_analyzer", {
				capabilities = capabilities,
			})
			vim.lsp.enable("lua_ls")
			vim.lsp.enable("wgsl_analyzer")
			vim.lsp.enable("bacon_ls")
		end,
	},
}
