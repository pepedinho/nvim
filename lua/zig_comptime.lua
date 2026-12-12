local M = {}

local ns = vim.api.nvim_create_namespace("zig_comptime")
local hl = "ZigComptimeSign"
local COLOR = "#BD93F9"

local QUERY = [[
	("comptime") @c
	(comptime_statement) @c
	("inline") @c
]]

local function apply_hl()
	vim.api.nvim_set_hl(0, hl, { fg = COLOR, default = true })
end

function M.refresh(buf)
	buf = buf or vim.api.nvim_get_current_buf()
	if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "zig" then return end

	local ok, parser = pcall(vim.treesitter.get_parser, buf, "zig")
	if not ok or not parser then return end
	local ok_query, q = pcall(vim.treesitter.query.parse, "zig", QUERY)
	if not ok_query then return end

	local lines = {}
	for _, node in q:iter_captures(parser:parse()[1]:root(), buf, 0, -1) do
		local first, _, last = node:range() -- lignes 0-indexed
		if node:type() == "comptime_statement" then
			for row = first, last do
				lines[row] = true
			end
		else
			lines[first] = true
		end
	end

	vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
	for row in pairs(lines) do
		vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
			sign_text = "⭍",
			sign_hl_group = hl,
			priority = 100,
		})
	end
end

function M.setup()
	apply_hl()

	vim.api.nvim_create_augroup("zig_comptime", { clear = true })
	vim.api.nvim_create_autocmd("ColorScheme", { callback = apply_hl })
	vim.api.nvim_create_autocmd(
		{ "BufReadPost", "LspAttach", "TextChanged", "InsertLeave", "BufWritePost" },
		{
			callback = function(ev)
				M.refresh(ev.buf)
			end,
		}
	)
end

return M
