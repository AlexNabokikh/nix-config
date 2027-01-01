{ pkgs, ... }:
{
  home.packages = with pkgs; [
    anki-bin
    awscli2
    brave
    dig
    fd
    go
    jq
    mos
    nh
    openconnect
    opentofu
    pipenv
    python3
    ripgrep
    # FIXME: temporary fix for telegram-desktop
    (telegram-desktop.override {
      unwrapped = telegram-desktop.unwrapped.override {
        microsoft-gsl = microsoft-gsl.overrideAttrs {
          doCheck = false;
        };
      };
    })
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
