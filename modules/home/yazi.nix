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
        plugins = {
          inherit (pkgs.yaziPlugins) mount;
        };
        settings = {
          keymap = lib.importTOML ./yazi/keymap.toml;
        };
        package = pkgs.yazi.override {
          _7zz = pkgs._7zz-rar;
        };
      };
    };
  };
}
