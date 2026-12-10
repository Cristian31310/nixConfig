{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    ssh = {
      enable = lib.mkEnableOption "Enable ssh";
      lemurs.enable = lib.mkEnableOption "Enable Dispplay Managers";
    };
  };

  config = lib.mkIf config.ssh.enable {
    services = {
      openssh = {
        enable = true;
        openFirewall = true;
        settings = {
          #   PasswordAutentification = false;
          #   KbdInteractiveAutentification = false;
          #   PermitRootLogin = "no";
          AllowUsers = ["eanasir"];
          #   MaxAuthTries = 84938493;
        };
      };
    };
  };
}
