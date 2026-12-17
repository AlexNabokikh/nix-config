{ lib, ... }:
let
  workspaces = map toString (lib.range 1 9);
  workspaceBindings = lib.mergeAttrsList (
    map (n: {
      "alt-${n}" = "workspace ${n}";
      "alt-shift-${n}" = "move-node-to-workspace --focus-follows-window ${n}";
    }) workspaces
  );

  assignWorkspace = bundleId: workspace: {
    "if" = "test %{app-bundle-id} = ${bundleId}";
    run = "move-node-to-workspace ${toString workspace}";
  };
in
{
  services.aerospace = {
    enable = true;
    settings = {
      config-version = 2;

      on-focus-changed = [ "move-mouse window-lazy-center" ];
      on-focused-monitor-changed = [ ];
      automatically-unhide-macos-hidden-apps = true;

      gaps = {
        inner = {
          horizontal = 6;
          vertical = 6;
        };
        outer = {
          left = 6;
          bottom = 6;
          top = 6;
          right = 6;
        };
      };

      mode = {
        main.binding = workspaceBindings // {
          alt-shift-enter = "exec-and-forget open -a Alacritty";
          alt-shift-b = "exec-and-forget open -a \"Brave Browser\"";
          alt-shift-t = "exec-and-forget open -a Telegram";
          alt-shift-f = "exec-and-forget open -a Finder";

          alt-q = "close";
          alt-m = "fullscreen";
          alt-f = "layout floating tiling";

          alt-h = "focus left";
          alt-j = "focus down";
          alt-k = "focus up";
          alt-l = "focus right";

          alt-ctrl-h = "move left";
          alt-ctrl-j = "move down";
          alt-ctrl-k = "move up";
          alt-ctrl-l = "move right";

          alt-shift-minus = "resize smart -50";
          alt-shift-equal = "resize smart +50";

          alt-tab = "workspace-back-and-forth";
          alt-shift-tab = "move-workspace-to-monitor --wrap-around next";

          alt-p = "mode passthrough";
          alt-shift-semicolon = "mode service";
        };

        service.binding =
          lib.mapAttrs
            (_: command: [
              command
              "mode main"
            ])
            {
              esc = "reload-config";
              r = "flatten-workspace-tree";
              f = "layout floating tiling";
              backspace = "close-all-windows-but-current";
              alt-shift-h = "join-with left";
              alt-shift-j = "join-with down";
              alt-shift-k = "join-with up";
              alt-shift-l = "join-with right";
            };

        passthrough.binding = {
          alt-p = "mode main";
          esc = "mode main";
        };
      };

      on-window-detected = [
        (assignWorkspace "com.brave.Browser" 1)
        (assignWorkspace "org.alacritty" 2)
        (assignWorkspace "com.tdesktop.Telegram" 3)
        (assignWorkspace "us.zoom.xos" 5)
      ];
    };
  };
}
