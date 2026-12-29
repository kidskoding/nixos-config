require("nvim-treesitter").install({
  "bash",
  "c",
  "c_sharp",
  "cmake",
  "cpp",
  "css",
  "dockerfile",
  "elm",
  "fish",
  "gitcommit",
  "gitignore",
  "go",
  "graphql",
  "haskell",
  "hcl",
  "html",
  "java",
  "javascript",
  "json",
  "julia",
  "just",
  "kotlin",
  "luau",
  "make",
  "nginx",
  "nix",
  "ocaml",
  "php",
  "proto",
  "python",
  "regex",
  "ruby",
  "rust",
  "scala",
  "scss",
  "sql",
  "svelte",
  "swift",
  "terraform",
  "toml",
  "tsx",
  "typescript",
  "typst",
  "vue",
  "xml",
  "yaml",
  "zig",
})

require("treesitter-context").setup({ max_lines = 3, separator = nil })

vim.treesitter.language.register("markdown", "mdx")

-- highlight and indent with treesitter when a parser exists for the filetype
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    if pcall(vim.treesitter.start) then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end,
})
