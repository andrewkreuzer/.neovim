local enable_monkeyc_treesitter = function()
  vim.filetype.add({
    extension = {
      mc = 'monkeyc',
      mb = 'monkeyc',
    },
  })
  local parser_config = require "nvim-treesitter.parsers".get_parser_configs()
  parser_config.monkeyc = {
    install_info = {
      url = "~/personal/garmin/tree-sitter-monkeyc",
      files = { "src/parser.c" },
      generate_requires_npm = false,
      requires_generate_from_grammar = false,
    },
    filetype = "monkeyc",
  }
end

return {
  'nvim-treesitter/playground',
  {
    'nvim-treesitter/nvim-treesitter',
    build = ':TSUpdate',
    config = function()
      require 'nvim-treesitter.configs'.setup {
        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = false },
        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "gnn",
            node_incremental = "grn",
            scope_incremental = "grc",
            node_decremental = "grm",
          },
        },
        playground = {
          enable = true,
          disable = {},
          updatetime = 25,
          persist_queries = false,
          keybindings = {
            toggle_query_editor = 'o',
            toggle_hl_groups = 'i',
            toggle_injected_languages = 't',
            toggle_anonymous_nodes = 'a',
            toggle_language_display = 'I',
            focus_language = 'f',
            unfocus_language = 'F',
            update = 'R',
            goto_node = '<cr>',
            show_help = '?',
          },
        }
      }
      enable_monkeyc_treesitter();
    end
  }
}
