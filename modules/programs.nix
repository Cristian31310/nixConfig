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
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    fish = {
      enable = true;
      interactiveShellInit = ''set -g fish_greeting "" '';
      shellAliases = {
        cd = "z";
      };
    };
    nix-ld.enable = true;

    neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;
      viAlias = true;
    };

    niri.enable = true;
  };
}
