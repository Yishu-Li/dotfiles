local map = vim.keymap.set

-- ------------------------------------------------------------
-- General
-- ------------------------------------------------------------

map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlight",
})

map("n", "<leader>w", "<cmd>write<CR>", {
	desc = "Save",
})

map("n", "<leader>q", "<cmd>quit<CR>", {
	desc = "Quit",
})

-- ------------------------------------------------------------
-- Buffers / windows
-- ------------------------------------------------------------

map("n", "<leader>-", "<cmd>split<CR>", {
	desc = "Split window below",
})

map("n", "<leader>|", "<cmd>vsplit<CR>", {
	desc = "Split window right",
})

map("n", "<S-BS>", function()
	vim.api.nvim_buf_delete(0, { force = false })
end, {
	desc = "Delete buffer",
})

map("n", "<C-BS>", "<cmd>close<CR>", {
	desc = "Close window",
})

map("n", "<leader>bn", "<cmd>enew<CR>", {
	desc = "New buffer",
})

map("n", "<leader>bd", function()
	vim.api.nvim_buf_delete(0, { force = false })
end, {
	desc = "Delete buffer",
})

map("n", "<leader>bb", function()
	MiniPick.builtin.buffers()
end, {
	desc = "Buffers",
})

map("n", "<S-l>", "<cmd>bnext<CR>", {
	desc = "Next buffer",
})

map("n", "<S-h>", "<cmd>bprevious<CR>", {
	desc = "Previous buffer",
})

-- ------------------------------------------------------------
-- Auto Completion
-- ------------------------------------------------------------

-- Manually trigger LSP completion
vim.keymap.set("i", "<C-Space>", function()
	vim.lsp.completion.get()
end, {
	desc = "LSP completion",
})

-- Ctrl-J: next completion item
vim.keymap.set("i", "<C-j>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-n>"
	end

	return "<C-j>"
end, {
	expr = true,
	desc = "Next completion item",
})

-- Ctrl-K: previous completion item
vim.keymap.set("i", "<C-k>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-p>"
	end

	return "<C-k>"
end, {
	expr = true,
	desc = "Previous completion item",
})

-- Tab:
--   - if completion menu is open and nothing is selected,
--     select the first item and accept it
--   - if an item is already selected, accept it
--   - otherwise, insert a normal Tab
vim.keymap.set("i", "<Tab>", function()
	if vim.fn.pumvisible() == 1 then
		local info = vim.fn.complete_info({ "selected" })

		if info.selected == -1 then
			return "<C-n><C-y>"
		end

		return "<C-y>"
	end

	return "<Tab>"
end, {
	expr = true,
	desc = "Accept completion",
})

-- Shift-Tab: previous completion item when popup is visible,
-- otherwise keep normal Shift-Tab behavior
vim.keymap.set("i", "<S-Tab>", function()
	if vim.fn.pumvisible() == 1 then
		return "<C-p>"
	end

	return "<S-Tab>"
end, {
	expr = true,
	desc = "Previous completion item",
})

-- ------------------------------------------------------------
-- Command-line Completion
-- ------------------------------------------------------------

-- Ctrl-J: next command-line completion item
vim.keymap.set("c", "<C-j>", function()
	if vim.fn.wildmenumode() == 1 then
		return "<C-n>"
	end

	return "<C-j>"
end, {
	expr = true,
	desc = "Next command-line completion",
})

-- Ctrl-K: previous command-line completion item
vim.keymap.set("c", "<C-k>", function()
	if vim.fn.wildmenumode() == 1 then
		return "<C-p>"
	end

	return "<C-k>"
end, {
	expr = true,
	desc = "Previous command-line completion",
})

-- ------------------------------------------------------------
-- Neovim / tmux pane navigation
-- ------------------------------------------------------------

map("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>")
map("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>")
map("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>")
map("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>")

-- ------------------------------------------------------------
-- mini.pick
-- RIPGREP_CONFIG_PATH is set in init.lua, so hidden files are included while
-- .git is excluded for both file search and grep.
-- ------------------------------------------------------------

map("n", "<leader>ff", function()
	MiniPick.builtin.files()
end, {
	desc = "Find files",
})

map("n", "<leader><space>", function()
	MiniPick.builtin.files()
end, {
	desc = "Find files",
})

map("n", "<leader>fg", function()
	MiniPick.builtin.grep_live()
end, {
	desc = "Live grep",
})

map("n", "<leader>fb", function()
	MiniPick.builtin.buffers()
end, {
	desc = "Buffers",
})

map("n", "<leader>fh", function()
	MiniPick.builtin.help()
end, {
	desc = "Help",
})

-- Lightweight file browser inside Neovim.
map("n", "<leader>fm", function()
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" then
		path = vim.uv.cwd()
	end
	MiniFiles.open(path, true)
end, {
	desc = "Mini files",
})

-- ------------------------------------------------------------
-- Yazi
-- ------------------------------------------------------------

map({ "n", "v" }, "<leader>yz", "<cmd>Yazi<CR>", {
	desc = "Yazi current file",
})

map("n", "<leader>yw", "<cmd>Yazi cwd<CR>", {
	desc = "Yazi working directory",
})

map("n", "<C-Up>", "<cmd>Yazi toggle<CR>", {
	desc = "Resume Yazi",
})

-- ------------------------------------------------------------
-- GitSign
-- ------------------------------------------------------------

map("n", "]h", function()
	require("gitsigns").nav_hunk("next")
end, {
	desc = "Next hunk",
})

map("n", "[h", function()
	require("gitsigns").nav_hunk("prev")
end, {
	desc = "Previous hunk",
})

map("n", "<leader>gp", require("gitsigns").preview_hunk, {
	desc = "Preview hunk",
})

map("n", "<leader>gs", require("gitsigns").stage_hunk, {
	desc = "Stage hunk",
})

map("n", "<leader>gr", require("gitsigns").reset_hunk, {
	desc = "Reset hunk",
})

map("n", "<leader>gb", function()
	require("gitsigns").blame_line({ full = true })
end, {
	desc = "Blame line",
})

map("n", "<leader>gg", "<cmd>Git status<CR>", {
	desc = "Git status",
})

-- ------------------------------------------------------------
-- Diagnostics
-- ------------------------------------------------------------

map("n", "<leader>e", vim.diagnostic.open_float, {
	desc = "Diagnostic",
})

map("n", "[d", function()
	vim.diagnostic.jump({ count = -1 })
end, {
	desc = "Previous diagnostic",
})

map("n", "]d", function()
	vim.diagnostic.jump({ count = 1 })
end, {
	desc = "Next diagnostic",
})

-- ------------------------------------------------------------
-- LSP
-- ------------------------------------------------------------

map("n", "gd", vim.lsp.buf.definition, {
	desc = "Go to definition",
})

map("n", "gr", vim.lsp.buf.references, {
	desc = "References",
})

map("n", "K", vim.lsp.buf.hover, {
	desc = "Hover documentation",
})

map("n", "<leader>rn", vim.lsp.buf.rename, {
	desc = "Rename",
})

map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {
	desc = "Code action",
})

-- ------------------------------------------------------------
-- Formatting
-- ------------------------------------------------------------

map({ "n", "v" }, "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, {
	desc = "Format",
})
