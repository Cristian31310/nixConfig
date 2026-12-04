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
    ./hardware/nvidia.nix
    ./hardware/bluetooth.nix
    ./gaming.nix
    ./virtualBox.nix
    ./nvim.nix
  ];
}
