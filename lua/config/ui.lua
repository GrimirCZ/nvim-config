-- Make LSP hover/signature popups rounded, sized, and slightly transparent
local border = "rounded"

vim.lsp.handlers["textDocument/hover"] =
  vim.lsp.with(vim.lsp.handlers.hover, {
    border = border,
    max_width = 80,
    max_height = 20,
  })

vim.lsp.handlers["textDocument/signatureHelp"] =
  vim.lsp.with(vim.lsp.handlers.signature_help, {
    border = border,
    max_width = 80,
    max_height = 20,
  })

-- Give all floating LSP windows rounded borders (e.g. :LspInfo)
pcall(function()
  require("lspconfig.ui.windows").default_options.border = border
end)

-- Global fallback for any LSP floating preview (adds transparency + border)
local orig = vim.lsp.util.open_floating_preview
function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
  opts = opts or {}
  opts.border = opts.border or border
  opts.winblend = opts.winblend or 10 -- 0..100, higher = more transparent
  opts.max_width = opts.max_width or 80
  opts.max_height = opts.max_height or 20
  opts.winhighlight = opts.winhighlight or "NormalFloat:NormalFloat,FloatBorder:FloatBorder"
  return orig(contents, syntax, opts, ...)
end

-- Softer border color (let colorscheme style it)
vim.api.nvim_set_hl(0, "FloatBorder", { link = "Comment" })
-- If the float background looks off with your theme, try:
-- vim.api.nvim_set_hl(0, "NormalFloat", { link = "Normal" })
