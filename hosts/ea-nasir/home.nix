{
  config,
  pkgs,
  lib,
  cfg,
  ...
}: {
  imports = [
    ../../modules/home/gaming.nix
    ../../modules/home/yazi.nix
    ../../modules/git.nix
    ../../modules/home/nvim.nix
  ];

  home.username = "eanasir";
  home.homeDirectory = "/home/eanasir";

  gaming = {
    enable = true;
    lutris.enable = true;
  };

  git.enable = true;
  yazi.enable = true;
  neovim.enable = false;

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = [
    pkgs.tetrio-desktop
  ];

  home.file = {
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };
  # config = lib.mkIf (cfg.enable && !config.submoduleSupport.enable) {
  #   home.packages = [cfg.package];
  # };
  programs.home-manager.enable = true;
}
