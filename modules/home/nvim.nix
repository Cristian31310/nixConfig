{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    neovim = {
      enable = lib.mkEnableOption "Enable Neovim";
    };
  };

  config = lib.mkIf config.neovim.enable {
    programs = {
      neovim = {
        enable = true;
        defaultEditor = true;
        vimAlias = true;
        viAlias = true;
      };
    };
  };
}
