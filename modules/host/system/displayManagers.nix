{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    displayManagers = {
      enable = lib.mkEnableOption "Enable Dispplay Managers";
      lemurs.enable = lib.mkEnableOption "Enable Dispplay Managers";
    };
  };

  config = lib.mkIf config.displayManagers.enable {
    services = {
      displayManager.lemurs.enable = config.displayManagers.lemurs.enable;
    };
  };
}
