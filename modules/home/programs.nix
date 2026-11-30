{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    programs-home = {
      enable = lib.mkEnableOption "Enable Apps";
      lutris = {
        enable = lib.mkEnableOption "Enable Lutris";
      };
    };

  };

  config = lib.mkIf config.programs-home.enable {
    programs = {
      lutris = {
        enable = config.programs-home.lutris.enable;
        extraPackages = with pkgs; [
          mangohud
          winetricks
          gamemode
        ];
      };
    };
  };
}
