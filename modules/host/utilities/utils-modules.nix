{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./gaming.nix
    ./themes.nix
    ./virtualBox.nix
  ];
}
