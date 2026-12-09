{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  programs = {
    zoxide = {
      enable = true;
      enableBashIntegration = true;
    };
    # hyprland = {
    #   enable = true;
    #   withUWSM = true;
    #   xwayland.enable = true;
    # };
    nix-ld.enable = true;

    # niri.enable = true;
  };
}
