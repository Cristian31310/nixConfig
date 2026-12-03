{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./apps.nix
    ./programs.nix
    ./security.nix
    ./servicios.nix
    ./themes.nix
    ./nvidia.nix
    ./bluetooth.nix
    ./gaming.nix
    ./nvim.nix
  ];
}
