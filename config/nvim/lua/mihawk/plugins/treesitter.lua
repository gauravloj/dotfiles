return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- branch = "main",
    commit = "ca581c3436fc2b236847f5b739ebc263739e5ca6",
    build = ":TSUpdate",
    -- main = "nvim-treesitter.configs", -- Sets main module to use for opts
    -- [[ Configure Treesitter ]] See `:help nvim-treesitter`
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "bash",
          "c",
          -- "c_sharp",
          -- "clojure",
          -- "cpp",
          -- "docker",
          "gitcommit",
          "gitignore",
          -- "java",
          "javascript",
          "json",
          "json5",
          "lua",
          "make",
          -- "markdown_inline",
          -- "markdown",
          "nginx",
          "powershell",
          "python",
          "rust",
          "sql",
          "ssh_config",
          "terraform",
          "toml",
          "typescript",
          "vim",
          "vimdoc",
          "yaml",
          -- "zig",
        },
        -- Autoinstall languages that are not installed
        auto_install = false,
        highlight = {
          enable = true,
          disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
              return true
            end
          end,
          -- Some languages depend on vim's regex highlighting system (such as Ruby) for indent rules.
          --  If you are experiencing weird indenting issues, add the language to
          --  the list of additional_vim_regex_highlighting and disabled languages for indent.
          additional_vim_regex_highlighting = false,
        },
        indent = { enable = true, disable = { "yaml" } },
      })
    end,
    -- There are additional nvim-treesitter modules that you can use to interact
    -- with nvim-treesitter. You should go explore a few and see what interests you:
    --
    --    - Incremental selection: Included, see `:help nvim-treesitter-incremental-selection-mod`
    --    - Show your current context: https://github.com/nvim-treesitter/nvim-treesitter-context
    --    - Treesitter + textobjects: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
    --
  },
}
