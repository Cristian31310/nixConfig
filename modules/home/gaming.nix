{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    gaming = {
      enable = lib.mkEnableOption "Enable Gaming";
      lutris = {
        enable = lib.mkEnableOption "Enable Lutris";
      };
    };
  };

  config = lib.mkIf config.gaming.enable {
    programs = {
      lutris = {
        enable = config.gaming.lutris.enable;
        extraPackages = with pkgs; [
          mangohud
          winetricks
          gamemode
        ];
      };
    };
  };
}
