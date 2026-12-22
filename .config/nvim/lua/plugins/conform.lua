local ok, conform = pcall(require, "conform")
if not ok then
  vim.notify("Failed to load conform\n")
  return
end

conform.setup({
  notify_on_error = false,
  format_on_save = function(bufnr)
    if vim.g.disable_format_on_save then
      return
    end
    local disable_filetypes = {}
    if disable_filetypes[vim.bo[bufnr].filetype] then
      return nil
    else
      return {
        timeout_ms = 500,
        lsp_format = 'fallback',
      }
    end
  end,
  formatters_by_ft = {
    lua = { 'stylua' },
    python = { 'ruff_format', 'ruff_organize_imports' },
    c = { 'clang_format' },
    cpp = { 'clang_format' },
    go = { 'gofmt' },
    javascript = { 'prettier' },
    typescript = { 'prettier' },
  },
})

vim.keymap.set('', '<leader>lf', function()
  require('conform').format { async = true, lsp_format = 'fallback' }
end, { desc = 'Format buffer' })

vim.keymap.set('', '<leader>lF', function()
  vim.g.disable_format_on_save = not vim.g.disable_format_on_save
end, { desc = 'Disable format-on-save' })
