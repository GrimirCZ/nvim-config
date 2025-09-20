local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Better navigation
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Write file" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Quit window" })
map("n", "<leader>h", "<C-w>h", { desc = "Move to left window" })
map("n", "<leader>j", "<C-w>j", { desc = "Move to lower window" })
map("n", "<leader>k", "<C-w>k", { desc = "Move to upper window" })
map("n", "<leader>l", "<C-w>l", { desc = "Move to right window" })
map("n", "<leader>sh", "<cmd>split<CR>", { desc = "Horizontal Split" })
map("n", "<leader>sv", "<cmd>vsplit<CR>", { desc = "Vertical Split" })

-- Diagnostics
map("n", "<leader>xx", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Telescope
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>",  { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>",    { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>",  { desc = "Help tags" })

-- Git
map("n", "<leader>gsh", "<cmd>Gitsigns stage_hunk<cr>", { desc = "Git - Stage hunk" })
map("n", "<leader>guh", "<cmd>Gitsigns undo_stage_hunk<cr>", { desc = "Git - Undo stage hunk" })
map("n", "<leader>grh", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Git - Reset hunk" })

-- LSP (set on_attach too, but keep some globals)
map("n", "K", vim.lsp.buf.hover, { desc = "LSP Hover" })
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
map("n", "gr", "<cmd>Telescope lsp_references<cr>", { desc = "References" })
map("n", "gi", vim.lsp.buf.implementation, { desc = "Implementation" })
map("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename symbol" })
map({"n","v"}, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code action" })
map("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end, { desc = "Format buffer" })
