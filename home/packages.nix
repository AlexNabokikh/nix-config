{ lib, pkgs, ... }:
let
  dockerCompat = pkgs.writeShellScriptBin "docker" ''
    exec ${lib.getExe pkgs.podman} "$@"
  '';
in
{
  home.packages = with pkgs; [
    anki-bin
    awscli2
    brave
    dig
    dockerCompat
    fd
    go
    jq
    mos
    nh
    openconnect
    opentofu
    pipenv
    podman
    podman-compose
    python3
    ripgrep
    telegram-desktop
  ];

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
      validateFiles.cli = true;
      cli.theme = {
        name = "system";
        mode = "dark";
      };
    };
  };
}
