{
  config,
  pkgs,
  inputs,
  lib,
  ...
}: {
  options = {
    nvim = {
      enable = lib.mkEnableOption "Enable Neovim";
    };
  };

  config = lib.mkIf config.nvim.enable {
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
