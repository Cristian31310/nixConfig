{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: let
  EDITOR = "nvim";
in {
  environment.variables = {
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_SESSION_DESKTOP = "Hyprland";
    EDITOR = EDITOR;
    SUDO_EDITOR = EDITOR;
    SYSTEMD_EDITOR = EDITOR;
    VISUAL = EDITOR;
  };
}
