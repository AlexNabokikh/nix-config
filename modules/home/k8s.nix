{
  config,
  lib,
  pkgs,
  ...
}:
let
  # List order determines the shortcuts, starting at Shift-1.
  resources = [
    "pods"
    "deployments"
    "nodes"
    "services"
    "ingress"
    "pulses"
    "events"
  ];
in
{
  home.packages = with pkgs; [
    kubectl
    kubectx
  ];

  programs = {
    zsh.shellAliases = {
      k = "kubectl";
      kctx = "kubectx";
      kns = "kubens";
    };

    k9s = {
      enable = true;
      settings.k9s.ui = {
        headless = true;
        logoless = true;
      };
      skins.transparent = "${config.programs.k9s.package}/share/k9s/skins/transparent.yaml";
      hotKeys = builtins.listToAttrs (
        lib.imap1 (
          index: resource:
          lib.nameValuePair "shift-${toString index}" {
            shortCut = "Shift-${toString index}";
            description = "Show ${resource}";
            command = resource;
          }
        ) resources
      );
    };
  };
}
