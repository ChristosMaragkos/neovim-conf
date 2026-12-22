-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")
vim.opt.clipboard = "unnamedplus"

vim.filetype.add({
	extension = {
		csproj = "xml",
		props = "xml",
		targets = "xml",
	},
})
vim.filetype.add({
	extension = {
		asm = "bmasm",
	},
})

vim.api.nvim_set_hl(0, "Pmenu", { fg = "#d3c6aa", bg = "#222C30" })
vim.api.nvim_set_hl(0, "NormalFloat", { fg = "#d3c6aa", bg = "#222C30" })

-- Use treesitter highlighting by default but fallback to native highlighting
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("UserTreesitterHighlight", { clear = true }),
	callback = function(args)
		local bufnr = args.buf
		local ft = vim.bo[bufnr].filetype
		if ft == "" then
			return
		end

		local lang = vim.treesitter.language.get_lang(ft) or ft

		-- Check if a compiled parser exists without throwing on unsupported filetypes.
		local ok_parser = pcall(vim.treesitter.language.add, lang)
		if not ok_parser then
			return
		end

		-- Check if a highlights query exists before starting.
		local ok_query = pcall(vim.treesitter.query.get, lang, "highlights")
		if not ok_query then
			return
		end

		-- Start Tree-sitter highlighting; if it fails, leave existing syntax/highlighting alone.
		pcall(vim.treesitter.start, bufnr, lang)
	end,
})
