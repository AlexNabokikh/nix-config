{
  imports = [
    ./hardware.nix
    ../../modules/nixos/base.nix
    ../../modules/nixos/gaming.nix
  ];

  # GameSir G7 Pro 8k wired connection
  boot.kernelParams = [ "usbcore.quirks=3537:10c5:r" ];

  networking.hostName = "energy";
  user.name = "nabokikh";
  system.stateVersion = "26.05";
}
