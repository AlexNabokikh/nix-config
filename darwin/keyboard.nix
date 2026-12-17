{ lib, ... }:
let
  remap = src: dst: {
    HIDKeyboardModifierMappingSrc = lib.fromHexString src;
    HIDKeyboardModifierMappingDst = lib.fromHexString dst;
  };

  hotKey = character: keyCode: modifiers: {
    enabled = true;
    value = {
      type = "standard";
      parameters = [
        character
        keyCode
        modifiers
      ];
    };
  };
in
{
  # Apply the Polish layout remaps only to the MacBook's built-in keyboard.
  launchd.user.agents.keyboard-remap.serviceConfig = {
    ProgramArguments = [
      "/usr/bin/hidutil"
      "property"
      "--matching"
      (builtins.toJSON {
        Product = "Apple Internal Keyboard / Trackpad";
        PrimaryUsagePage = 1;
        PrimaryUsage = 6;
      })
      "--set"
      (builtins.toJSON {
        UserKeyMapping = [
          # Fn → left Control
          (remap "0xff00000003" "0x7000000e0")
          # Right Command → right Option
          (remap "0x7000000e7" "0x7000000e6")
          # Swap section symbol (§) and backtick/tilde
          (remap "0x700000035" "0x700000064")
          (remap "0x700000064" "0x700000035")
        ];
      })
    ];
    RunAtLoad = true;
    KeepAlive = false;
  };

  system.defaults = {
    NSGlobalDomain = {
      ApplePressAndHoldEnabled = false;
      InitialKeyRepeat = 20;
      KeyRepeat = 2;
      NSAutomaticCapitalizationEnabled = false;
      NSAutomaticDashSubstitutionEnabled = false;
      NSAutomaticQuoteSubstitutionEnabled = false;
      NSAutomaticSpellingCorrectionEnabled = false;
    };

    CustomUserPreferences = {
      "com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
        "60".enabled = false; # Previous input source
        "61" = hotKey 32 49 524288; # Next input source → Option+Space
        "64".enabled = false; # Spotlight search
        "65".enabled = false; # Spotlight file search
        "98".enabled = false; # Help menu
        "184" = hotKey 114 15 655360; # Screenshot and recording options → Shift+Option+R
        "238" = hotKey 99 8 1310720; # Center window → Control+Command+C
      };

      # Lock screen → Ctrl+Command+L, Paste without formatting → Ctrl+Shift+V
      NSGlobalDomain.NSUserKeyEquivalents = {
        "Lock Screen" = "@^l";
        "Paste and Match Style" = "^$v";
      };

      # Use Control for common Brave shortcuts.
      "com.brave.Browser".NSUserKeyEquivalents = {
        "Actual Size" = "^0";
        "Close Tab" = "^w";
        "Find..." = "^f";
        "New Private Window" = "^$n";
        "New Tab" = "^t";
        "Reload This Page" = "^r";
        "Reopen Closed Tab" = "^$t";
        "Zoom In" = "^=";
        "Zoom Out" = "^-";
      };
    };
  };
}
