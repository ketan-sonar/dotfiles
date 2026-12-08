vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.winborder = "rounded"
vim.opt.colorcolumn = "80"
vim.opt.wrap = false
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.swapfile = false
local undodir = vim.fn.stdpath("data") .. "/undodir"
vim.fn.mkdir(undodir, "p")
vim.opt.undodir = undodir
vim.opt.undofile = true
vim.opt.scrolloff = 4
vim.opt.splitbelow = true
vim.opt.splitright = true

vim.g.mapleader = " "

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/nvim-mini/mini.nvim",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/HCHogan/sleuth.nvim",
})
require("nvim-treesitter").setup()
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
require("catppuccin").setup({ transparent_background = true })
vim.cmd.colorscheme("catppuccin")
require("mini.ai").setup()
require("mini.icons").setup()
require("mini.icons").mock_nvim_web_devicons()
require("mini.pairs").setup()
require("mini.surround").setup()
require("lualine").setup({
	options = {
		component_separators = { left = "", right = "" },
		section_separators = { left = "", right = "" },
	},
	sections = { lualine_b = { { "branch", icon = "" } } },
})
require("sleuth").setup({
	modeline = true,
	editorconfig = true,
	neighbor_limit = 8,
	max_lines = 256,
})

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/folke/lazydev.nvim",
	"https://github.com/rafamadriz/friendly-snippets",
	{ src = "https://github.com/saghen/blink.cmp", version = "v1" },
	"https://github.com/rachartier/tiny-inline-diagnostic.nvim",
	"https://github.com/stevearc/conform.nvim",
})
require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"rust_analyzer",
		"gopls",
		"clangd",
		"pyright",
		"stylua",
		"ruff",
	},
})
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = "Format buffer" })
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostics" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code actions" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
require("lazydev").setup({
	library = {
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
	},
})
require("blink.cmp").setup({
	fuzzy = { implementation = "prefer_rust" },
	keymap = { preset = "super-tab" },
})
require("tiny-inline-diagnostic").setup({
	preset = "ghost",
	transparent_cursorline = true,
})
vim.diagnostic.config({ virtual_text = false })
vim.diagnostic.open_float = require("tiny-inline-diagnostic.override").open_float
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		python = { "ruff" },
		rust = { "rustfmt" },
		go = { "gofmt" },
		c = { "clang-format" },
		cpp = { "clang-format" },
	},
})
vim.keymap.set("n", "<leader>cf", function()
	require("conform").format({
		async = true,
		lsp_format = "fallback",
	})
end, { desc = "Format buffer" })

vim.pack.add({ "https://github.com/stevearc/oil.nvim" })
require("oil").setup()
vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory" })

vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" })

vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })
require("fzf-lua").setup()
vim.keymap.set("n", "<leader>sf", "<cmd>FzfLua files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>sg", "<cmd>FzfLua live_grep<cr>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>sb", "<cmd>FzfLua buffers<cr>", { desc = "Find buffers" })
vim.keymap.set("n", "<leader>sm", "<cmd>FzfLua manpages<cr>", { desc = "Find manpages" })

vim.pack.add({
	"https://github.com/neogitorg/neogit",
	"https://github.com/lewis6991/gitsigns.nvim",
})
vim.keymap.set("n", "<leader>g", "<cmd>Neogit<cr>", { desc = "Open Neogit" })
require("gitsigns").setup()

vim.keymap.set("n", "<leader>m", "<cmd>make<cr>", { desc = "Run make" })
vim.keymap.set("n", "<leader>j", "<cmd>cnext<cr>", { desc = "Next quickfix item" })
vim.keymap.set("n", "<leader>k", "<cmd>cprev<cr>", { desc = "Previous quickfix item" })

vim.keymap.set("n", "<leader>w", "<cmd>update<cr>", { desc = "Save buffer" })
vim.keymap.set("n", "<leader>o", "<cmd>update<cr><cmd>source<cr>", { desc = "Source buffer" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })

vim.keymap.set("v", "<C-y>", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<C-p>", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set("v", "<C-p>", '"+P', { desc = "Paste from system clipboard" })

vim.keymap.set("n", "<leader>cl", function()
	local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
	vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear multicursor cursors" })

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) test",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		vim.highlight.on_yank()
	end,
})
vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>", { desc = "Clear highlight" })
