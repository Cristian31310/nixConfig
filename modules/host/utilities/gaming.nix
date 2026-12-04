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

      steam = {
        enable = lib.mkEnableOption "Enable Steam";
        enableGamesScope = lib.mkEnableOption "Help Scaling and Aspect ratios";
      };

      gamemode = {
        enable = lib.mkEnableOption "Enable GameMode";
      };
    };
  };

  config = lib.mkIf config.gaming.enable {
    programs = {
      steam = {
        enable = config.gaming.steam.enable;
        remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
        dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
        localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
        gamescopeSession.enable = config.gaming.steam.enableGamesScope;
      };

      gamemode.enable = config.gaming.gamemode.enable;
    };
  };
}
