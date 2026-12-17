{
  imports = [
    ./alacritty.nix
    ./git.nix
    ./kubernetes.nix
    ./neovim
    ./packages.nix
    ./scripts
    ./shell.nix
    ./tmux.nix
  ];

  home.stateVersion = "26.11";
  xdg.enable = true;
}
