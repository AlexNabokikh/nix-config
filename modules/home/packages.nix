{
  lib,
  pkgs,
  ...
}:
let
  # On NixOS, the podman service and docker alias come from modules/nixos/base.nix.
  docker = pkgs.writeShellScriptBin "docker" ''
    exec ${lib.getExe pkgs.podman} "$@"
  '';
in
{
  programs = {
    btop = {
      enable = true;
      settings = {
        color_theme = "TTY";
        theme_background = false;
        vim_keys = true;
        proc_sorting = "memory";
      };
    };

    granted.enable = true;

    opencode = {
      enable = true;
      mutableSettings = true;
      cli.theme = {
        name = "system";
        mode = "dark";
      };
    };
  };

  home.packages =
    with pkgs;
    [
      awscli2
      brave
      dig
      fd
      go
      jq
      nh
      openconnect
      opentofu
      pipenv
      podman-compose
      python3
      ripgrep
      telegram-desktop
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
      anki-bin
      docker
      mos
      podman
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      anki
      wl-clipboard
    ];
}
