{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./nvim.nix
    ./programs.nix
    ./apps.nix
  ];
}
