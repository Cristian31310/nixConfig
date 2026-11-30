{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    lutris = {
      enable = lib.mkEnableOption "Enable Lutris";
    };
    programs = {
      enable = lib.mkEnableOption "Enable Apps";
    };
  };

  config = lib.mkIf config.programs.enable {
    programs = {
      lutris = {
        enable = config.lutris.enable;
        extraPackages = with pkgs; [
          mangohud
          winetricks
          gamemode
        ];
      };
    };
  };
}
