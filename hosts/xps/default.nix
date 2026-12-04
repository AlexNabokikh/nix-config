{
  imports = [ ./hardware.nix ];

  networking.hostName = "xps";
  user.name = "nabokikh";
  system.stateVersion = "26.11";

  services.thermald.enable = true;
}
