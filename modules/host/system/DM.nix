{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    desktopsManagers = {
      enable = lib.mkEnableOption "Enable desktopsManagers";
      hyprland = {
        enable = lib.mkEnableOption "Enable Hyprland";

        withUWSM = lib.mkOption {
          default = true;
          description = "Enable UWSM";
        };

        xwayland.enable = lib.mkOption {
          default = true;
          description = "Enable xwayland";
        };
      };

      niri.enable = lib.mkEnableOption "Enable Niri";
    };
  };

  config = lib.mkIf config.desktopsManagers.enable {
    programs = {
      hyprland = {
        enable = config.desktopsManagers.hyprland.enable;
        withUWSM = config.desktopsManagers.hyprland.withUWSM;
        xwayland.enable = config.desktopsManagers.hyprland.xwayland.enable;
      };

      niri.enable = config.desktopsManagers.niri.enable;
    };
  };
}
