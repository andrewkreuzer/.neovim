return {
  {
    'neovim/nvim-lspconfig',
    config = function()
      vim.lsp.enable('gopls')
      vim.lsp.enable('clangd')
      vim.lsp.enable('pyright')
      vim.lsp.enable('ocamllsp')
      vim.lsp.enable('ts_ls')
      vim.lsp.enable('nixd')
      vim.lsp.enable('zls')
      vim.lsp.enable('terraformls')
      vim.lsp.enable('jdtls')
      vim.lsp.enable('lua_ls')
      vim.lsp.enable('svelte')
      vim.lsp.config('yamlls', {
        settings = {
          ['yamlls'] = {
            schemas = {
              -- kubernetes = "*.yaml",
              ["http://json.schemastore.org/github-workflow"] = ".github/workflows/*",
              ["http://json.schemastore.org/github-action"] = ".github/action.{yml,yaml}",
              ["http://json.schemastore.org/kustomization"] = "kustomization.{yml,yaml}",
              ["http://json.schemastore.org/chart"] = "Chart.{yml,yaml}",
            },
          },
        }
      })
      vim.lsp.enable('yamlls')

      if not NIX then
        require("mason-lspconfig").setup {
          ensure_installed = {
            'html',
            'cssls',
            'ts_ls',
            'pyright',
            'terraformls',
            'tflint',
            'jsonls',
            'svelte',
            'bashls',
            'dockerls',
            'yamlls',
            'html',
            'graphql',
            'gopls',
          }
        }
      end

      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(args)
          local bufopts = { noremap = true, silent = true, buffer = args.buf }
          vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, bufopts)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
          vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
          vim.keymap.set('n', '<space>f', function() vim.lsp.buf.format { async = true } end, bufopts)
          vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, bufopts)
          vim.keymap.set('n', '<space>k', vim.lsp.buf.signature_help, bufopts)
          vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, bufopts)
          vim.keymap.set('n', '<space>ca', vim.lsp.buf.code_action, bufopts)
          vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, bufopts)
          vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
          vim.keymap.set('n', '<space>wl', function()
            print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
          end, bufopts)
        end,
      })

      vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
        pattern = { "*.mc" },
        callback = function(_)
          vim.lsp.start({
            name = 'monkeyclsp',
            cmd = { 'target/debug/monkeyc_lsp_rs' },
            root_dir = vim.fs.dirname(vim.fs.find({ 'App.mc' }, { upward = true })[1]),
          })
        end
      })
    end,
  },
  'onsails/lspkind-nvim',
}
