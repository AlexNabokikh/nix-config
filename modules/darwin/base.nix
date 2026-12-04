{
  config,
  lib,
  pkgs,
  ...
}:
let
  docker = pkgs.writeShellScriptBin "docker" ''
    exec ${lib.getExe pkgs.podman} "$@"
  '';
in
{
  imports = [
    ../common.nix
    ./aerospace.nix
    ./keyboard.nix
    ./system-preferences.nix
  ];

  nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin";

  environment.systemPackages = [
    docker
    pkgs.mos
    pkgs.podman
  ];

  users.users.${config.user.name} = {
    home = "/Users/${config.user.name}";
  };

  security.sudo.extraConfig = ''
    ${config.user.name}    ALL = (ALL) NOPASSWD: ALL
  '';

  system.primaryUser = config.user.name;
}
