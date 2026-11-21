return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      go = { "goimports" },
      hcl = { "tofu_fmt" },
      markdown = { "prettier" },
      nix = { "nixfmt" },
      opentofu = { "tofu_fmt" },
      python = { "ruff_organize_imports", "ruff_format" },
      terraform = { "tofu_fmt" },
      ["terraform-vars"] = { "tofu_fmt" },
      yaml = { "prettier" },
    },
  },
}
