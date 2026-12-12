{
  pkgs,
  ...
}:

{
  imports = [ ./hardware.nix ];

  # GameSir G7 Pro 8k wired connection
  boot.kernelParams = [ "usbcore.quirks=3537:10c5:r" ];

  programs.steam = {
    enable = true;
    extraPackages = [ pkgs.adwaita-icon-theme ];
  };

  # Lower the default audio quantum for gaming.
  services.pipewire.extraConfig.pipewire."10-gaming" = {
    "context.properties"."default.clock.quantum" = 256;
  };

  networking.hostName = "energy";
  user.name = "nabokikh";
  system.stateVersion = "26.11";
}
