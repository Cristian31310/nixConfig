{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    ./gaming.nix
    ./nvim.nix
    ./yazi.nix
    ./git.nix
  ];
}
