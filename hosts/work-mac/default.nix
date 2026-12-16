{ lib, ... }:
let
  remap = src: dst: {
    HIDKeyboardModifierMappingSrc = lib.fromHexString src;
    HIDKeyboardModifierMappingDst = lib.fromHexString dst;
  };
in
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
}
