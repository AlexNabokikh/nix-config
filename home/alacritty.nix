{
  config,
  pkgs,
  ...
}:
let
  # Terminal tools inherit this palette through ANSI colors.
  normal = {
    black = "#1d1d20";
    red = "#f38ba8";
    green = "#a6e3a1";
    yellow = "#f9e2af";
    blue = "#89b4fa";
    magenta = "#cba6f7";
    cyan = "#94e2d5";
    white = "#cdd6f4";
  };
  bright = normal // {
    black = "#6c6c70";
    white = "#b4befe";
  };

  binding = mods: key: chars: {
    inherit mods key chars;
    mode = "~Vi|~Search";
  };
  promptNewline = ''\u001b\u000d'';
  unitSeparator = ''\u001f'';
in
{
  home.packages = [ pkgs.nerd-fonts.meslo-lg ];

  programs.alacritty = {
    enable = true;
    settings = {
      colors = {
        inherit normal bright;
        primary = {
          background = normal.black;
          foreground = normal.white;
          bright_foreground = bright.white;
        };
        cursor = {
          text = normal.black;
          cursor = normal.white;
        };
        selection = {
          text = normal.white;
          background = "#2e2e32";
        };
      };

      terminal.shell = {
        program = config.programs.tmux.shell;
        args = [
          "-l"
          "-c"
          "exec tmux new-session -A -s main"
        ];
      };

      window = {
        decorations = "buttonless";
        dynamic_padding = true;
        padding = {
          x = 2;
          y = 1;
        };
      };

      keyboard.bindings = [
        (binding "Shift" "Enter" promptNewline)
        (binding "Command" "Enter" promptNewline)
        (binding "Control" "/" unitSeparator)
      ];

      font = {
        size = 15;
        normal.family = "MesloLGS Nerd Font Mono";
      };

      selection.save_to_clipboard = true;
    };
  };
}
