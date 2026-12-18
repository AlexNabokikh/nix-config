{
  imports = [
    ./alacritty.nix
    ./git.nix
    ./kubernetes.nix
    ./neovim
    ./packages.nix
    ./shell.nix
    ./tmux.nix
  ];

  home.stateVersion = "26.11";
  xdg.enable = true;
}
