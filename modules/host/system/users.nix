{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    users = {
      enable = lib.mkEnableOption "Enable Dispplay Managers";
    };
  };

  config = lib.mkIf config.networking.enable {
    users.users.eanasir = {
      isNormalUser = true;
      description = "ea-nasir";
      extraGroups = ["networkmanager" "wheel" "docker" "seat" "audio" "cdrom"];
      packages = with pkgs; [];
    };
# Cambiar a shell
    users.extraUsers.eanasir = {
      shell = pkgs.fish;
    };
  };
}
