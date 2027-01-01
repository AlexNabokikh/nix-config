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

  home = {
    preferXdgDirectories = true;
    stateVersion = "26.11";
  };
  xdg.enable = true;
}
