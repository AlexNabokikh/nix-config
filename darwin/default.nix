let
  username = "alexander.nabokikh";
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
  nixpkgs.overlays = [
    (_: prev: {
      # FIXME: temoporary fix for telegram-desktop
      microsoft-gsl = prev.microsoft-gsl.overrideAttrs {
        doCheck = false;
      };
    })
  ];

  nix = {
    channel.enable = false;
    optimise.automatic = true;
    settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  # Home Manager initializes completion and the prompt.
  programs.zsh = {
    enableBashCompletion = false;
    enableCompletion = false;
    promptInit = "";
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    users.${username} = import ../home;
  };
}
