{
  networking.hostName = "PL-OLX-KCGXHGK3PY";
  user.name = "alexander.nabokikh";
  system.stateVersion = 7;

  # Apple MacBook Air M4 with polish layout keyboard rebinding.
  # /usr/bin/hidutil under System Settings → Privacy & Security → Input Monitoring.
  # Use +, then Command+Shift+G in the file chooser to enter /usr/bin/hidutil.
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
          {
            # Fn (0xff00000003) -> left Control (0x7000000e0).
            HIDKeyboardModifierMappingSrc = 1095216660483;
            HIDKeyboardModifierMappingDst = 30064771296;
          }
          {
            # Right Command -> right Option
            HIDKeyboardModifierMappingSrc = 30064771303;
            HIDKeyboardModifierMappingDst = 30064771302;
          }
          # Swap section symbol (§) and backtick/tilde
          {
            HIDKeyboardModifierMappingSrc = 30064771125;
            HIDKeyboardModifierMappingDst = 30064771172;
          }
          {
            HIDKeyboardModifierMappingSrc = 30064771172;
            HIDKeyboardModifierMappingDst = 30064771125;
          }
        ];
      })
    ];
    RunAtLoad = true;
    KeepAlive = false;
  };
}
