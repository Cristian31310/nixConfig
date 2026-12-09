{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  programs = {
    fish = {
      enable = true;
      interactiveShellInit = ''set -g fish_greeting "" '';
      shellAliases = {
        cd = "z";
      };
    };
  };

  users.extraUsers.eanasir = {
    shell = pkgs.fish;
  };
}
