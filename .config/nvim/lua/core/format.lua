local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff_format" },
		sh = { "shfmt" },
		bash = { "shfmt" },
		zsh = { "shfmt" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		javascriptreact = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		yaml = { "prettier" },
		markdown = { "prettier" },
		html = { "prettier" },
		css = { "prettier" },
	},

	format_on_save = function(bufnr)
		if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
			return
		end

		return {
			timeout_ms = 1000,
			lsp_format = "fallback",
		}
	end,
})

vim.api.nvim_create_user_command("FormatDisable", function(args)
	if args.bang then
		vim.b.disable_autoformat = true
		print("Auto format disabled for current buffer")
	else
		vim.g.disable_autoformat = true
		print("Auto format disabled globally")
	end
end, {
	desc = "Disable auto format",
	bang = true,
})

vim.api.nvim_create_user_command("FormatEnable", function(args)
	if args.bang then
		vim.b.disable_autoformat = false
		print("Auto format enabled for current buffer")
	else
		vim.g.disable_autoformat = false
		print("Auto format enabled globally")
	end
end, {
	desc = "Enable auto format",
	bang = true,
})

-- toggle keybinds
vim.keymap.set("n", "<leader>uf", function()
	vim.g.disable_autoformat = not vim.g.disable_autoformat

	if vim.g.disable_autoformat then
		print("Auto format OFF")
	else
		print("Auto format ON")
	end
end, {
	desc = "Toggle auto format",
})
