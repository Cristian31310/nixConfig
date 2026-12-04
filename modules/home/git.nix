{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    git = {
      enable = lib.mkEnableOption "Enable Git";
      name = lib.mkOption {
        default = "Cristian31310";
      };
      email = lib.mkOption {
        default = "cristian.martin.almendros@gmail.com";
      };
    };
  };

  config = lib.mkIf config.git.enable {
    programs = {
      git = {
        enable = true;
        settings = {
          user = {
            name = config.git.name;
            email = config.git.email;
          };
          safe = {
            directory = "/home/eanasir/.config/nixos/";
          };
          init.defaultBranch = "main";
        };
      };
    };
  };
}
