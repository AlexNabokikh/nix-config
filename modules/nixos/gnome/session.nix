# GNOME user session: shell extensions, dconf, look and feel.
{
  lib,
  pkgs,
  ...
}:
let
  wallpaperLight = ../../../assets/wallpapers/wallpaper-light.png;
  wallpaperDark = ../../../assets/wallpapers/wallpaper-dark.png;

  inherit (lib.hm.gvariant)
    mkTuple
    mkUint32
    ;

  customKeybindingPath = "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings";

  customKeybindings = {
    alacritty = {
      binding = "<Super><Shift>Return";
      command = "alacritty";
      name = "Alacritty";
    };
    brave = {
      binding = "<Super><Shift>b";
      command = "brave";
      name = "Brave";
    };
    files = {
      binding = "<Super><Shift>f";
      command = "nautilus";
      name = "Files";
    };
    telegram = {
      binding = "<Super><Shift>t";
      command = "Telegram";
      name = "Telegram";
    };
    gradia-full = {
      binding = "<Control><Alt>s";
      command = "gradia --screenshot=full";
      name = "Gradia Full Screenshot";
    };
    gradia-interactive = {
      binding = "<Super><Shift>s";
      command = "gradia --screenshot";
      name = "Gradia Interactive Screenshot";
    };
  };
in
{
  home = {
    pointerCursor = {
      enable = true;
      dotIcons.enable = false;
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };
    # GNOME/gsd-xsettings picks the cursor size itself (scaling-aware); don't pin it.
    sessionVariables.XCURSOR_SIZE = null;

    packages = with pkgs; [
      gradia
      morewaita-icon-theme
    ];
  };

  qt = {
    enable = true;
    platformTheme.name = "xdgdesktopportal";
  };

  programs.gnome-shell = {
    enable = true;
    extensions = map (package: { inherit package; }) (
      with pkgs.gnomeExtensions;
      [
        auto-move-windows
        blur-my-shell
        clipboard-history
        pop-shell
        rounded-window-corners-native
      ]
    );
  };

  dconf.settings = lib.mkMerge [
    {
      # Appearance & desktop
      "org/gnome/desktop/background" = {
        picture-uri = "file://${wallpaperLight}";
        picture-uri-dark = "file://${wallpaperDark}";
      };

      "org/gnome/desktop/interface" = {
        color-scheme = "prefer-dark";
        enable-hot-corners = false;
        icon-theme = "MoreWaita";
        show-battery-percentage = true;
      };

      "org/gnome/settings-daemon/plugins/color" = {
        night-light-enabled = true;
        night-light-schedule-automatic = false;
        night-light-temperature = mkUint32 4000;
      };

      "org/gnome/desktop/session".idle-delay = mkUint32 0;
      "org/gnome/desktop/sound".event-sounds = false;
      "org/gnome/gnome-session".logout-prompt = false;
      "org/gnome/settings-daemon/plugins/power".sleep-inactive-ac-type = "nothing";
      "org/gnome/shell".favorite-apps = [ ];

      # Input & peripherals
      "org/gnome/desktop/input-sources".sources = [
        (mkTuple [
          "xkb"
          "pl"
        ])
        (mkTuple [
          "xkb"
          "ru"
        ])
      ];

      "org/gnome/desktop/peripherals/keyboard" = {
        delay = mkUint32 300;
        repeat-interval = mkUint32 30;
      };

      "org/gnome/desktop/peripherals/mouse".accel-profile = "flat";

      # Keybindings
      "org/gnome/desktop/wm/keybindings" = {
        close = [ "<Super>q" ];
        minimize = [ ];
        move-to-center = [ "<Control><Alt>c" ];

        maximize = [ ];
        unmaximize = [ ];
        move-to-monitor-left = [ ];
        move-to-monitor-right = [ ];
        move-to-monitor-up = [ ];
        move-to-monitor-down = [ ];

        switch-applications = [ "<Alt>Tab" ];
        switch-applications-backward = [ "<Shift><Alt>Tab" ];

        toggle-fullscreen = [ "<Super><Shift>m" ];
        toggle-maximized = [ "<Super>m" ];

        switch-to-workspace-1 = [ "<Super>1" ];
        switch-to-workspace-2 = [ "<Super>2" ];
        switch-to-workspace-3 = [ "<Super>3" ];
        switch-to-workspace-4 = [ "<Super>4" ];
        switch-to-workspace-5 = [ "<Super>5" ];

        move-to-workspace-1 = [ "<Super><Shift>1" ];
        move-to-workspace-2 = [ "<Super><Shift>2" ];
        move-to-workspace-3 = [ "<Super><Shift>3" ];
        move-to-workspace-4 = [ "<Super><Shift>4" ];
        move-to-workspace-5 = [ "<Super><Shift>5" ];
      };

      "org/gnome/mutter/keybindings" = {
        toggle-tiled-left = [ ];
        toggle-tiled-right = [ ];
      };

      "org/gnome/settings-daemon/plugins/media-keys" = {
        custom-keybindings = map (name: "/${customKeybindingPath}/${name}/") (
          builtins.attrNames customKeybindings
        );

        logout = [ "<Control><Alt>q" ];
        rotate-video-lock-static = [ ];
        screensaver = [ "<Control><Alt>l" ];
      };

      "org/gnome/shell/keybindings" = {
        focus-active-notification = [ ];
        screenshot = [ ];
        show-screen-recording-ui = [ "<Super><Shift>r" ];
        show-screenshot-ui = [ ];

        toggle-quick-settings = [ "<Super>c" ];
        toggle-message-tray = [ "<Super>n" ];

        switch-to-application-1 = [ ];
        switch-to-application-2 = [ ];
        switch-to-application-3 = [ ];
        switch-to-application-4 = [ ];
        switch-to-application-5 = [ ];
        switch-to-application-6 = [ ];
        switch-to-application-7 = [ ];
        switch-to-application-8 = [ ];
        switch-to-application-9 = [ ];
      };

      # Window management, tiling & extensions
      "org/gnome/desktop/wm/preferences" = {
        button-layout = "";
        focus-mode = "sloppy";
      };

      "org/gnome/mutter" = {
        auto-maximize = false;
        edge-tiling = false;
        focus-change-on-pointer-rest = false;
      };

      "org/gnome/shell/extensions/pop-shell" = {
        gap-inner = mkUint32 1;
        gap-outer = mkUint32 1;
        mouse-cursor-focus-location = mkUint32 4;
        tile-by-default = true;
      };

      "org/gnome/shell/extensions/auto-move-windows".application-list = [
        "brave-browser.desktop:1"
        "Alacritty.desktop:2"
        "org.telegram.desktop.desktop:3"
        "steam.desktop:4"
      ];

      "org/gnome/shell/extensions/clipboard-history" = {
        cache-size = 20;
        display-mode = 3;
        history-size = 100;
        toggle-menu = [ "<Shift><Alt>v" ];
      };

      # Apps & locale
      "be/alexandervanhee/gradia" = {
        exit-method = "none";
        overwrite-screenshot = true;
      };

      "org/gnome/nautilus/preferences".default-folder-viewer = "list-view";
      "org/gtk/gtk4/settings/file-chooser".show-hidden = true;

      # Regional formats; the locale is compiled in by i18n.extraLocales in ./default.nix.
      "system/locale".region = "en_IE.UTF-8";
    }
    (lib.mapAttrs' (
      name: value: lib.nameValuePair "${customKeybindingPath}/${name}" value
    ) customKeybindings)
  ];

  xdg = {
    terminal-exec = {
      enable = true;
      settings.default = [ "Alacritty.desktop" ];
    };
    configFile."pop-shell/config.json".text = builtins.toJSON {
      float = [
        { class = "be.alexandervanhee.gradia"; }
        { class = "crx_.*"; }
        { class = "org.gnome.Calculator"; }
        { class = "wl-clipboard"; }
        {
          class = "^(steam|steamwebhelper)$";
          title = ".*(login|sign in|loading|starting|updating|splash|logout|log out|sign out).*";
        }
        { title = "crx_.*"; }
        { title = "^(.*is sharing (your screen|a window)\\.)$"; }
      ];
    };
  };
}
