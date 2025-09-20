local servers =  {
  "clangd",
  -- Manual setup at the end
  "lua_ls",
  -- "powershell_es",
  "hls",
  "vimls",
  "ltex",
  "pyright",
  "rust_analyzer",
  "zls"
}

local capabilities = require('cmp_nvim_lsp').default_capabilities(vim.lsp.protocol.make_client_capabilities())

local keymap = require'lsp-keymaps'

for _, lsp in ipairs(servers) do
  local config = {
    capabilities = capabilities,
    on_attach = keymap,
    flags = {
      -- This will be the default in neovim 0.7+
      debounce_text_changes = 150,
    }
  }

  if (lsp == 'sumneko_lua') then
    config['settings'] = {
      Lua = {
        runtime = {
          -- Tell the language server which version of Lua you're using (most likely LuaJIT in the case of Neovim)
          version = 'LuaJIT',
        },
        diagnostics = {
          -- Get the language server to recognize the `vim` global
          globals = {'vim'},
        },
        workspace = {
          -- Do not show up that thing
          checkThirdParty = false,
          -- Make the server aware of Neovim runtime files
          library = vim.api.nvim_get_runtime_file("", true),
        },
        -- Do not send telemetry data containing a randomized but unique identifier
        telemetry = {
          enable = false,
        },
      },
    }
  elseif (lsp == 'powershell_es') then
    config['shell'] = {
      bundle_path = '~/Build/PowerShellEditorServices/module',
      shell = '/usr/local/bin/pwsh',
    }
  elseif (lsp == "ltex") then
    config['settings'] = {
      ltex = {
        language = 'cs'
      }
    }
  end

  require('lspconfig')[lsp].setup(config)
end
