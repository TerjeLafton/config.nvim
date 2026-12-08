return {
  {
    "corigne/swank.nvim",
    lazy = false,
    opts = {
      leader = vim.g.maplocalleader,
      autostart = {
        enabled = true,
        implementation = "sbcl",
      },
    },
    config = function(_, opts)
      require("swank").setup(opts)

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "lisp",
        callback = function(args)
          vim.schedule(function()
            pcall(vim.keymap.del, "n", "<C-k>", { buffer = args.buf })
          end)
        end,
      })
    end,
  },
  {
    "eraserhd/parinfer-rust",
    lazy = false,
    build = "cargo build --release",
    init = function()
      vim.g.parinfer_mode = "smart"
    end,
  },
}
