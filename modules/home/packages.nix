{
  lib,
  pkgs,
  ...
}:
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
      (if pkgs.stdenv.hostPlatform.isDarwin then anki-bin else anki)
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
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      gnumake
      wl-clipboard
    ];
}
