# GNOME desktop (system side). The user session lives in ./session.nix.
{
  config,
  pkgs,
  ...
}:
{
  home-manager.users.${config.user.name}.imports = [ ./session.nix ];

  # Compile en_IE into glibc so GNOME's Formats setting (./session.nix) can use it.
  # The timezone is set imperatively in GNOME Settings / `timedatectl`, as on macOS.
  i18n.extraLocales = [ "en_IE.UTF-8/UTF-8" ];

  services = {
    avahi.enable = false;
    desktopManager.gnome.enable = true;
    displayManager.gdm.enable = true;
    dleyna.enable = false;
    geoclue2.enable = false;
    gnome = {
      core-apps.enable = false;
      gnome-browser-connector.enable = false;
      gnome-initial-setup.enable = false;
      gnome-online-accounts.enable = false;
      gnome-remote-desktop.enable = false;
      gnome-user-share.enable = false;
      localsearch.enable = false;
      rygel.enable = false;
      sushi.enable = true;
      tinysparql.enable = false;
    };
    orca.enable = false;
    speechd.enable = false;
  };

  programs.seahorse.enable = true;

  environment = {
    systemPackages = with pkgs; [
      gnome-calculator
      gnome-text-editor
      loupe
      nautilus
      showtime
    ];

    gnome.excludePackages = with pkgs; [
      gnome-tecla
      gnome-tour
      gnome-user-docs
    ];
  };
}
