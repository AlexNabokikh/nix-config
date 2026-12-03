{
  lib,
  pkgs,
  ...
}:
let
  copyCmd = if pkgs.stdenv.hostPlatform.isDarwin then "pbcopy" else "wl-copy";
in
{
  home.packages = lib.optionals pkgs.stdenv.hostPlatform.isLinux [
    pkgs.gnumake
    pkgs.wl-clipboard
  ];

  programs = {
    zsh = {
      enable = true;
      defaultKeymap = "viins";
    };

    # Atuin owns Ctrl-R; fzf's history widget is disabled below to avoid conflict.
    atuin = {
      enable = true;
      settings = {
        inline_height = 25;
        invert = true;
        search_mode = "fuzzy";
      };
      flags = [ "--disable-up-arrow" ];
    };

    fzf = {
      enable = true;
      historyWidget.command = "";
      defaultOptions = [
        "--bind '?:toggle-preview'"
        "--bind 'ctrl-e:execute(nvim -- {+})'"
        "--bind 'ctrl-y:execute-silent(echo {+} | ${copyCmd})'"
        "--color=base16,border:bright-black"
        "--gutter=' '"
        "--height=40%"
        "--info=inline"
        "--layout=reverse"
        "--marker='✓'"
        "--pointer='▶'"
        "--prompt='~ '"
      ];
    };

    eza = {
      enable = true;
      extraOptions = [ "--group-directories-first" ];
    };

    starship = {
      enable = true;
      settings = {
        add_newline = false;
        format =
          "$username$hostname$directory"
          + "$git_branch$git_commit$git_state$git_status"
          + "$nix_shell$cmd_duration"
          + "$line_break$jobs$status$character";
        right_format = "$kubernetes";

        kubernetes = {
          contexts = [
            {
              context_pattern = ".*/(?P<cluster>.+)";
              context_alias = "$cluster";
            }
          ];
          disabled = false;
          format = "[$symbol$context( $namespace)]($style)";
          symbol = "󱃾 ";
        };
      };
    };
  };
}
