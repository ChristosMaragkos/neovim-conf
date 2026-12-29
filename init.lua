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

		local ok_parser = pcall(vim.treesitter.language.add, lang)
		if not ok_parser then
			return
		end

		local ok_query = pcall(vim.treesitter.query.get, lang, "highlights")
		if not ok_query then
			return
		end

		pcall(vim.treesitter.start, bufnr, lang)
	end,
})
