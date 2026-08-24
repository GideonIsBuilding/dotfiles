local has_cmp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
local capabilities = has_cmp and cmp_nvim_lsp.default_capabilities() or nil

-- 1. Native Neovim LSP configurations
vim.lsp.config('gopls', {
    cmd = { 'gopls' },
    filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
    root_markers = { 'go.mod', 'go.work', '.git' },
    capabilities = capabilities,
    settings = {
        gopls = {
            analyses = {
                unusedparams = true,
                shadow = true,
            },
            staticcheck = true,
            gofumpt = true,
            completeUnimported = true,
            usePlaceholders = true,
        },
    },
})

vim.lsp.config('rust_analyzer', {
    capabilities = capabilities,
})

vim.lsp.config('clangd', {
    capabilities = capabilities,
})

vim.lsp.config('yamlls', {
    capabilities = capabilities,
    settings = {
        yaml = {
            schemas = {
                kubernetes = "*.yaml",
                ["http://json.schemastore.org/github-workflow"] = ".github/workflows/*",
                ["http://json.schemastore.org/github-action"] = ".github/action.{yml,yaml}",
            },
        },
    },
})

vim.lsp.config('jsonls', {
    capabilities = capabilities,
})

vim.lsp.config('marksman', {
    capabilities = capabilities,
})

vim.lsp.config('pyright', {
    capabilities = capabilities,
})

-- 2. Setup Mason & Mason-lspconfig
local has_mason, mason = pcall(require, "mason")
local has_mason_lspconfig, mason_lspconfig = pcall(require, "mason-lspconfig")

if has_mason then
  mason.setup()
end

if has_mason_lspconfig then
  mason_lspconfig.setup({
    ensure_installed = {
      "gopls",          -- Go
      "rust_analyzer",  -- Rust
      "clangd",         -- C/C++
      "yamlls",         -- YAML / Kubernetes / GitHub Actions
      "jsonls",         -- JSON
      "marksman",       -- Markdown
      "pyright",        -- Python
    }
  })
end

-- 3. LSP Attach Keybindings
vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP keybindings',
    callback = function(event)
        local opts = { buffer = event.buf, noremap = true, silent = true }
        vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, opts)
        vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
        vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format({ async = true }) end, opts)
    end,
})
