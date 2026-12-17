-- Stock Catppuccin Mocha with Adwaita's dark surface (#1d1d20) matching Alacritty.
return {
  "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    color_overrides = {
      mocha = {
        base = "#1d1d20",
        mantle = "#17171a",
        crust = "#111113",
      },
    },
  },
}
