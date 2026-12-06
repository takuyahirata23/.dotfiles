return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local parsers = {
      "javascript",
      "typescript",
      "elixir",
      "heex",
      "tsx",
      "lua",
      "vim",
      "vimdoc",
      "query",
      "sql",
      "rust",
      "css",
      "gitignore",
      "markdown",
      "markdown_inline",
    }
    require('nvim-treesitter').install(parsers)

    -- Enable highlighting and indent for any filetype that has a parser
    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
