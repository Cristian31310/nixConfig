{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    yazi = {
      enable = lib.mkEnableOption "Enable Yazi";
    };
  };

  config = lib.mkIf config.yazi.enable {
    programs = {
      yazi = {
        enable = true;
        # Aquí puedes definir tu configuración
        # plugins = {
        #   inherit (pkgs.yaziPlugins) mount;
        # };
        settings = {
        };

        keymap = {
          mgr = {
            prepend_keymap = [
              {
                on = ["M"];
                run = "plugin mount";
                desc = "mount";
              }
            ];
          };
        };

        package = pkgs.yazi.override {
          _7zz = pkgs._7zz-rar;
        };

        plugins = with pkgs.yaziPlugins; {
          mount = {
            package = mount;
          };
        };
      };
    };
  };
}
