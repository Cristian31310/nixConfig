{
  inputs,
  lib,
  config,
  ...
}: {
  options = {
    bluetooth = {
      enable = lib.mkEnableOption "Enable bluetooth";
      blueman.enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Enable Blueman";
      };
    };
  };

  config = lib.mkIf config.bluetooth.enable {
    hardware = {
      bluetooth = {
        enable = true;
        powerOnBoot = true;

        settings = {
          General = {
            Experimental = true;
            FastConnectable = true;
          };

          Policy = {
            AutoEnable = true;
          };
        };
      };
    };

    services.blueman.enable = config.bluetooth.blueman.enable;
  };
}
