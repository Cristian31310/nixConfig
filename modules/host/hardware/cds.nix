{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    cds = {
      enable = lib.mkEnableOption "Enable CD-rom";
      udisks2.enable = lib.mkEnableOption "Enable CD-rom";
    };
  };

  config = lib.mkIf config.cds.enable {
    services = {
      udev.enable = true;
      udev.extraRules = ''
        # Optical Drive access for K3b
        KERNEL=="sr[0-9]*", GROUP="cdrom", MODE="0660"
      '';
    };
  };
}
