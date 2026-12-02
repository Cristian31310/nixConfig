{
  config,
  pkgs,
  lib,
  cfg,
  ...
}: {
  imports = [
    ../../modules/home/programs.nix
    ../../modules/home/yazi.nix
    ../../modules/git.nix
  ];

  home.username = "eanasir";
  home.homeDirectory = "/home/eanasir";

  programs-home = {
    enable = true;
    lutris.enable = true;
  };

  git.enable = true;
  yazi.enable = true;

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
