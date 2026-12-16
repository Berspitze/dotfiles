vim.bo.expandtab = true
vim.bo.shiftwidth = 4
vim.bo.tabstop = 4
vim.bo.softtabstop = 4

function _G.fsharp_indent()
	local prev = vim.fn.prevnonblank(vim.v.lnum - 1)
	if prev == 0 then return 0 end

	-- previous line without trailing comment and spaces
	local line = vim.fn.getline(prev):gsub("//.*$", ""):gsub("%s+$", "")
	local indent = vim.fn.indent(prev)

	local openers = {
		"=$", "%->$", "<%-$", "[%(%[{|]$",
		"%f[%w]then$", "%f[%w]else$", "%f[%w]do$", "%f[%w]with$",
		"%f[%w]try$", "%f[%w]finally$", "%f[%w]function$",
	}
	for _, pattern in ipairs(openers) do
		if line:match(pattern) then
			return indent + vim.fn.shiftwidth()
		end
	end
	return indent
end

vim.bo.indentexpr = "v:lua.fsharp_indent()"
vim.bo.indentkeys = "!^F,o,O" -- only indent on new lines, not while typing
