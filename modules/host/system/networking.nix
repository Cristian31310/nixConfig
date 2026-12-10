{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    networking = {
      enable = lib.mkEnableOption "Enable Dispplay Managers";
    };
  };

  config = lib.mkIf config.networking.enable {
    networking = {
      hostName = "ea-nasir";
      useDHCP = lib.mkDefault true;
      networkmanager.enable = true;
      firewall.allowedTCPPorts = [5501 5173 8080 3306 80 22];
      # networking.firewall.allowedUDPPorts = [ ... ];
      # networking.firewall.enable = false;
    };
  };
}
