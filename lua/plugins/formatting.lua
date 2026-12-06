return {
  "stevearc/conform.nvim",
  cmd = "ConformInfo",
  opts = {
    formatters_by_ft = {
      haskell = { "ormolu" },
      gleam = { "gleam" },
      go = { "gofumpt" },
      lua = { "stylua" },
      nix = { "alejandra" },
      json = { "biome" },
      rust = { "rustfmt" },
      typescript = { "biome" },
      yaml = { "yamlfmt" },
      qml = { "qmlformat" },
      roc = { "roc" },
      zig = { "zigfmt" },
    },
  },
}
