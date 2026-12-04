{ lib, ... }:
{
  imports = [
    ./alacritty.nix
    ./git.nix
    ./k8s.nix
    ./neovim
    ./packages.nix
    ./scripts
    ./shell.nix
    ./tmux.nix
  ];

  home.stateVersion = lib.mkDefault "26.11";
  xdg.enable = true;
}
