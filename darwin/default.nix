{ lib, pkgs, ... }:
let
  username = "alexander.nabokikh";

  docker = pkgs.writeShellScriptBin "docker" ''
    exec ${lib.getExe pkgs.podman} "$@"
  '';
in
{
  imports = [
    ./aerospace.nix
    ./keyboard.nix
    ./system-preferences.nix
  ];

  system = {
    primaryUser = username;
    stateVersion = 7;
  };

  users.users.${username}.home = "/Users/${username}";
  security.sudo.extraConfig = ''
    ${username}    ALL = (ALL) NOPASSWD: ALL
  '';

  nixpkgs.config.allowUnfree = true;
  nix = {
    channel.enable = false;
    optimise.automatic = true;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  environment.systemPackages = [
    docker
    pkgs.mos
    pkgs.podman
  ];

  # Home Manager initializes completion and the prompt.
  programs.zsh = {
    enableBashCompletion = false;
    enableGlobalCompInit = false;
    promptInit = "";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.${username} = import ../home;
  };
}
