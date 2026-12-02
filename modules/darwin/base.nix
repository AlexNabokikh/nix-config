{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ../common.nix
    ./aerospace.nix
    ./keyboard.nix
    ./system-preferences.nix
  ];

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin";

  users.users.${config.user.name} = {
    home = "/Users/${config.user.name}";
  };

  security.sudo.extraConfig = ''
    ${config.user.name}    ALL = (ALL) NOPASSWD: ALL
  '';

  system.primaryUser = config.user.name;
}
