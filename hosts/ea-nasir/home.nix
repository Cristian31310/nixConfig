{
  config,
  pkgs,
  ...
}: {
  imports = [
    ../../modules/home/programs.nix
    ../../modules/git.nix
  ];

  home.username = "eanasir";
  home.homeDirectory = "/home/eanasir";

  programs-home = {
    enable = true;
    lutris.enable = true;
  };

  git.enable = true;

  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = [
    pkgs.tetrio-desktop
  ];

  home.file = {
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.home-manager.enable = true;
}
